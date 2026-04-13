.DEFAULT_GOAL := help

.PHONY: help all clean brick csvw dc_elements dc_terms dcat foaf odrl org owl prof prov qb rdf rdfs sdo shacl skos ssn vann void xsd

##@ Helpers

help:  ## Display this help
	@awk 'BEGIN {FS = ":.*##"; printf "\nUsage:\n  make \033[36m\033[0m\n"} /^[a-zA-Z_-]+:.*?##/ { printf "  \033[36m%-24s\033[0m %s\n", $$1, $$2 } /^##@/ { printf "\n\033[1m%s\033[0m\n", substr($$0, 5) } ' $(MAKEFILE_LIST)

all: brick csvw dc_elements dc_terms dcat foaf odrl org owl prof prov qb rdf rdfs sdo shacl skos ssn vann void xsd  ## Download all ontologies

clean:  ## Remove all downloaded RDF files in out/
	rm -f out/*.ttl out/*.rdf out/*.xsd

##@ RDF Ontologies

brick: out/brick.ttl  ## Brick Schema 1.4.4 — building metadata ontology

csvw: out/csvw.ttl  ## CSV on the Web (CSVW) vocabulary

dc_elements: out/dc_elements.ttl  ## Dublin Core Metadata Element Set (legacy 15 terms)

dc_terms: out/dc_terms.ttl  ## DCMI Metadata Terms (full Dublin Core vocabulary)

dcat: out/dcat.ttl  ## Data Catalog Vocabulary (DCAT) 3

foaf: out/foaf.rdf  ## Friend of a Friend (FOAF) vocabulary

odrl: out/odrl.rdf  ## Open Digital Rights Language (ODRL) 2.2

org: out/org.ttl  ## Organization Ontology (W3C ORG)

owl: out/owl.ttl  ## OWL 2 Web Ontology Language schema

prof: out/prof.ttl  ## Profiles Vocabulary (PROF)

prov: out/prov.ttl  ## PROV-O: Provenance Ontology

qb: out/qb.ttl  ## RDF Data Cube Vocabulary

rdf: out/rdf.ttl  ## RDF 1.2 core vocabulary

rdfs: out/rdfs.ttl  ## RDF Schema 1.1 vocabulary

sdo: out/sdo.ttl  ## Schema.org vocabulary (latest)

shacl: out/shacl.ttl  ## Shapes Constraint Language (SHACL)

skos: out/skos.rdf  ## Simple Knowledge Organization System (SKOS)

ssn: out/ssn.ttl  ## Semantic Sensor Network (SSN) ontology

vann: out/vann.rdf  ## VANN: vocabulary for annotating vocabulary descriptions

void: out/void.ttl  ## Vocabulary of Interlinked Datasets (VoID) — LOV mirror

xsd: out/xsd.xsd  ## XML Schema datatypes (XSD, not RDF)

out:
	mkdir -p $@

out/brick.ttl: | out
	curl -fsSL -o $@ https://brickschema.org/schema/1.4.4/Brick.ttl

out/csvw.ttl: | out
	curl -fsSL -o $@ https://www.w3.org/ns/csvw.ttl

out/dc_elements.ttl: | out
	curl -fsSL -o $@ https://www.dublincore.org/specifications/dublin-core/dcmi-terms/dublin_core_elements.ttl

out/dc_terms.ttl: | out
	curl -fsSL -o $@ https://www.dublincore.org/specifications/dublin-core/dcmi-terms/dublin_core_terms.ttl

out/dcat.ttl: | out
	curl -fsSL -o $@ https://www.w3.org/ns/dcat3.ttl

out/foaf.rdf: | out
	curl -fsSL -o $@ http://xmlns.com/foaf/spec/index.rdf

out/odrl.rdf: | out
	curl -fsSL -o $@ https://www.w3.org/ns/odrl/2/ODRL22.rdf

out/org.ttl: | out
	curl -fsSL -o $@ https://www.w3.org/ns/org.ttl

out/owl.ttl: | out
	curl -fsSL -o $@ https://www.w3.org/2002/07/owl.ttl

out/prof.ttl: | out
	curl -fsSL -H "Accept: text/turtle" -o $@ https://www.w3.org/ns/dx/prof/

out/prov.ttl: | out
	curl -fsSL -o $@ https://www.w3.org/ns/prov-o.ttl

out/qb.ttl: | out
	curl -fsSL -o $@ https://raw.githubusercontent.com/UKGovLD/publishing-statistical-data/master/specs/src/main/vocab/cube.ttl

out/rdf.ttl: | out
	curl -fsSL -o $@ https://www.w3.org/1999/02/22-rdf-syntax-ns.ttl

out/rdfs.ttl: | out
	curl -fsSL -o $@ https://www.w3.org/2000/01/rdf-schema.ttl

out/sdo.ttl: | out
	curl -fsSL -o $@ https://schema.org/version/latest/schemaorg-current-https.ttl

out/shacl.ttl: | out
	curl -fsSL -o $@ https://www.w3.org/ns/shacl.ttl

out/skos.rdf: | out
	curl -fsSL -o $@ https://www.w3.org/TR/skos-reference/skos.rdf

out/ssn.ttl: | out
	curl -fsSL -o $@ https://www.w3.org/ns/ssn/ssn.ttl

out/vann.rdf: | out
	curl -fsSL -o $@ https://vocab.org/vann/vann-vocab-20100607.rdf

out/void.ttl: | out
	curl -fsSL -o $@ https://lov.linkeddata.es/dataset/lov/vocabs/void/versions/2011-03-06.n3

out/xsd.xsd: | out
	curl -fsSL -o $@ https://www.w3.org/2001/XMLSchema.xsd
