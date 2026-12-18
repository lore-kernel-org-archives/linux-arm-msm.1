Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797630682;
	b=v6rt4PhzzZV9qu/Qw6HFe7wACu9j1cxwxsiD5/MFe2GpYRoUDH7iY+mozaC5K/HY0psY
	 fPD3CeWL13MuRSZHtTLTE/Rvxtj7eHI0IMWFmvkbhRepqk8SpSi5n3xMtC952d0WhkSiW
	 260+9w2NuevJzFqTXbF4KSKp0jZyc4Yy6QW7i+/Av7q0NHCQIIwpySTfSx/k/phzL9+Ui
	 iFec/Jk9ycw1GREB1VxFftWxeSTgYhdGVBAD8JFTMh1Fa7GzHBgKtFeKkUHdtKwIvRa10
	 ZOmh81Xcyut88LRnGVzNcot41HlbJv6LcoHJRPSZu5+i5IE4KxcOcmAdQNRc9nSvr0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=;
	b=S9FB9Y7JKTU8wy9ius5ZbsO3b0qTqPGNKbN7vw5d93V1pnSTg71LCg0A3vkzBRi63sEI
	 TaHcX2+ySD4j6QrHOoYf4Nxp2xqIlixplA01gL4ByKByydnfEWkQB3tE+pF/DO+Jo/d80
	 hV1A11+C6oiB/6q5nSjsvrET+kmi9PPJDWa5qPf1/W8urhpCo7aMrkAs9JjPry6dXf5uG
	 ZzLV6FHtXg1qDCRgXlJW1wYoQrips0HyBoWCgzBWbP3DHoyt3Agy5yr6jm2UEeywL2Pd0
	 BpTJ+CQUufXMSvE2wZVn6BTmHR/72c6vnEN8OfGeRz44VtTeKHBbeodLfC0nBz5mDmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=P5Maw209;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED934606A336
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 21:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED934606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=P5Maw209
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so3100204a12.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:51:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797630680; cv=none;
        d=google.com; s=arc-20260327;
        b=J+ZU53qVoETmfKj1vqeVzQUEk55bq2QBfK6cAxrbVfwh7V3AydffTb6UBOhu4GvL5X
         Vbflxd4mJ04I3bZM6cYroi6vjOgNB2nQzrQIWfZ/dEiMw/eaHyFGVOyMeI31AXrCN1We
         QVZ2Q89Cxk0kbDhEWykJzerMz9sMLpH3msblenRbQnjZvHj+Bx6+NHhHzDrwmwQdxi3S
         Kbs6RCAIpy9xAFoCdCEdAFooAYcNC3g2pl8DeXd+lzonJuFvJv2khyJ4MWaoCCAITTc6
         /ETpKVlooozJJq8gS+VY82X/FykVMbf6OUl7S7D3tTBQL05+/1QS7uEU4LjqCJvk6SxE
         KXgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=;
        fh=tRLm48p4L7V1D1LZuF+PBvwgQFbkyxOA1t7085FZH3U=;
        b=qIc2jYQ7ihmdwG2P2LEh/jfOojKuc5/X1kN/DF5/ISMSyJIv1IY3BF6o1rHSJU+n2h
         PoDCNYROMQsAUyoaDqvA14PpKfDuoH6PbbCK4F1y8wQAiN1Gq8Qhp4NVhmO4/T0NekZx
         XO53z1HgNfdg8F3rHE3jMPvuHCEFKiEf829tXsXVf/QatqRLkb19pvmoADoxNj6epSO5
         W24ttKMlXOq/jRjugWuWFfRN52ogmMvwD0tk7KwUNZZZlznp59Jy4jgd8BuCJqZr2bPA
         DIulIvm2kL5svq5JLll0IQXvFEN1n23fv83Po6RUpcAcfeP8qT5S3D/BYc2XEzMCfxuh
         9TiQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797630680; x=1798235480; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=;
        b=P5Maw209lG7IYFWUoK06chLCe13TacoM1moM88Qn4Ge2zObU5YsUGbiPd4qHONwgwn
         beSrzJSp05APHsDi1m805SKM7xesNeUJv6Jj5Su4SwjvObpmec4o13gu3ULg37qXxmxr
         ur9mITtyrKQMfZTJsIE273vRq9f/7Phw/YZMs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797630680; x=1798235480;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=;
        b=gH3VVhGrDl6f6GVFE4JI/QR8+6Iff2MYQS/c4SNaPUVBHwv6fNo4/PNpkytbmZmdai
         l86PwDXpZ4RP1/l3SlXBWTr/ICicm+LAAGfgsTQoQ7S1rHVev+lmeqvH445hS428W9tg
         AVKGx0mlWFBycUHlbj4lVHjbKJcd+pCPSyht9VLRYC6afFfaE6JyBYAloVP6YjgOqiFA
         raHIv+esWx3GjYqYG0UEn1gSsAcQ0sn8DIJn1A7FzIJ2Xa2/R3oHZcZF+TS1eiBggW+c
         XUV3jGNXhXr+sMGkonlIrgWi+tbPLXqcOHpnhPTmGzi0cW6QZadu+9SgHHVfcmBTzZOC
         IGqA==
X-Forwarded-Encrypted: i=1; AL+hErGBO33vO0Erhm2I7kAk6UZ+Skjjhz8ebeXfW7yh4M/xYUN9hXUrQCckyrGTzQc1W7rjLQuSJSj43+gDyknZ@vger.kernel.org
X-Gm-Message-State: AB4q+uFOhuBp+9EcJhsoerdvkGnnqjBDjSEV/FEcGVxgx01WkBQBjnDi
	7DgB224y68iZTj8240ZP3TQVtBK9QSapC8k0luA+kvHe33tKS7sUjrDGyS+X0QxulfV3vR6TTG8
	M9SHuYFlGctaDirPLHX6b6KR+k7Dtv2SXzvZwNnq3
X-Gm-Gg: AZFdTZdOq1fQUsulj0E8VsjJL894j7rGuBPgIuZlk6wqHxtG3H7u7z5t84ulFCJCU96
	ozLzHKQ0/nMto3wXrwv9Lr32EpSjiTBkxgKYs4lQvtm9zHaAv7WKeOE16N7GX2pkFgOskRvlEj7
	ab8nHS6H50MFanh6RH6xAjmqe4terH8c7XvicKSb1lN5H+4gN40Pb0dz7q+DY3LGzFt4wtJsuUW
	zDr7tvFZhgfxlixDivmyM+tPMvhmE0UVnp3COISIcWuQvze/R7olb+S3biHPGDJD0WidJBmONgl
	F6ATY/2+OkPm+mpfhFDMsUaxLMnu8nNLWnxrKxNFVG5hJMl9RdNhsXQPCDMjQUv182o1+/LfySI
	MmD5ZCY5eEe4+09pduNIMkLZDPoYWVoDwdpLFsoSINURecNLyLfilENEfsSspCFTx2sqBOQYyuL
	zsWsyCVHd32KqWttCM
X-Received: by 2002:a05:6402:c11b:b0:6c6:b09a:ac8c with SMTP id
 4fb4d7f45d1cf-6cb36444920mr3313398a12.39.1797630680488; Fri, 18 Dec 2026
 13:51:20 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 16:51:18 -0500
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 15:01:27 -0800
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261113210918.356261-1-dianders@chromium.org>
References: <20261113210918.356261-1-dianders@chromium.org>
From: Simon Glass <sjg@chromium.org>
Date: Fri, 18 Dec 2026 16:51:18 -0500
X-Gm-Features: Aa3M54pW3FO-g-bCz6J0XlLRi3pq81TLmfKe8aK6PK2bLkpjm7Y3c-2r5ROsBZs
Message-ID: <CAFLszTi_C+dJY6j4CF2ermA033PFBW6jMNGoYe2vstziiXLOjg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/5] arm64: Add FIT configurations for
 sc7180-trogdor and google,lga
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Julius Werner <jwerner@chromium.org>, Michal Simek <michal.simek@amd.com>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Will Deacon <will@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org, 
	Saravana Kannan <saravanak@kernel.org>, Brian Norris <briannorris@chromium.org>, 
	Abel Vesa <abelvesa@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Bjorn Andersson <andersson@kernel.org>, David Sterba <dsterba@suse.com>, 
	Jonathan Corbet <corbet@lwn.net>, Josh Poimboeuf <jpoimboe@kernel.org>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Manuel Ebner <manuelebnerli@mailbox.org>, 
	Marco Elver <elver@google.com>, Mark Rutland <mark.rutland@arm.com>, 
	Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, Nick Terrell <terrelln@fb.com>, 
	"Peter Zijlstra (Intel)" <peterz@infradead.org>, Randy Dunlap <rdunlap@infradead.org>, Rong Xu <xur@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, cros-qcom-dts-watchers@chromium.org, 
	linux-doc@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	workflows@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Doug,

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:

> 1. It uses a checked-in `.fitconfig` configuration file alongside the
>    `.dts` files to select which DTBs belong in the FIT image and to
>    associate metadata with each board's configuration in
>    `scripts/make_fit.py` [1].

Thanks for reworking this - it is a lot smaller and simpler than v1.

On v1 you said the list would need to be updated in parallel with the
Makefile but you didn't see a significantly better way to do it, and
that you wanted the list to limit which DTBs get compiled. Both are
fair, but the trogdor file shows the cost: it holds nothing but the 47
section headers already listed in qcom/Makefile, so a new trogdor
board added to the Makefile is silently left out of the FIT unless
someone also updates the .fitconfig file. Since you are reworking the
format for v3 anyway (the dtb-dir section), perhaps a section name
could be a glob such as 'sc7180-trogdor-*.dtb' ? That still limits
what is compiled, since the filter in Makefile.dtbs can take the same
pattern with % in place of * and match it against all-dtb. A family
with no per-board metadata then needs only one line, and lga can still
use one section per board. What do you think?

Regards,
Simon
