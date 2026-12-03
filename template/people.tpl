{combine_css path="themes/default/css/people.css"}
<nav class="navbar navbar-contextual navbar-expand-lg {$theme_config->navbar_contextual_style} {$theme_config->navbar_contextual_bg} sticky-top mb-5">
    <div class="container{if $theme_config->fluid_width}-fluid{/if}">
        <div class="navbar-brand mr-auto"><a href="{$U_HOME}">{'Home'|@translate}</a>{$LEVEL_SEPARATOR}<a href>{'People'|@translate}</a></div>
    </div>
</nav>

{include file='infos_errors.tpl'}

<div class="container{if $theme_config->fluid_width}-fluid{/if}">

{if isset($people)}
    <ul class="people-list">
{foreach from=$people item=person}
        <li>
            <a class="people-list-person" href="{$person.url}">
{if isset($person.face)}
                <span class="people-list-face" style="background-image:url('{$person.src}');background-size:{$person.face.size}% auto;background-position:{$person.face.x}% {$person.face.y}%;"></span>
{else}
                <span class="people-list-face people-list-face-empty">{$person.initial|escape:html}</span>
{/if}
                <span class="people-list-name">{$person.name|escape:html}</span>
                <span class="people-list-counter">{$person.counter|@translate_dec:'%d photo':'%d photos'}</span>
            </a>
        </li>
{/foreach}
    </ul>
{/if}

</div> <!-- content -->

{if !empty($navbar)}
<div class="container{if $theme_config->fluid_width}-fluid{/if}">
{include file='navigation_bar.tpl' fragment=''|@get_extent:'navbar'}
</div>
{/if}
