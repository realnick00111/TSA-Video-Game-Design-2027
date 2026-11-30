// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function find_partner(this, obj) {
    var found = noone;
    with (obj) {
        if (id != this.id && link_id == this.link_id) {
            found = id;
        }
    }
    return found;
}