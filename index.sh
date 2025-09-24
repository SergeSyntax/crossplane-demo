kind create cluster
helm install crossplane \
crossplane-stable/crossplane \
--namespace crossplane-system \
--create-namespace \
--wait
kubectl create secret generic aws-secret --from-file=credentials=$HOME/.aws/credentials
kubectl apply -f ./providers
kubectl apply -f ./managed/config/
