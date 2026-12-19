Role Name
=========

Setup and admin user with passwordless sudo privleges and ssh access.

Role Variables
--------------

```yaml
root_user: "root"
admin_user: "debian"
admin_user_pub_key: "{{ lookup('file', '~/.ssh/id_rsa.pub') }}"
```

License
-------

BSD
