Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601951;
	b=B/7wRI+av1GniImSW2ZfWjD50e01W5RXq52dSjNgthz0vpFTv5GpY56BApyfjQPXHWyO
	 NP7FEdciF6mRN+aFfOV7GFVuI0NygKo+T+eQOZ/M4sNHxFblAv0hh8/SQTBvVAtTuCSPQ
	 ceIAuafuN6SGv9vPeGyTvLEnrhNF6/JFd+xTKy3aw4DtCyNCF3bUqbXQPy9k2jPV9cNra
	 mGbC9KMN4uahRTeLDIwtmrz0xKr/lBhlGefER9KfhkQDKcodm5/Dq+NfgKWVC3FOHHHdd
	 aZVVWOVEsFIrBlSEOPMvlkRf/Kw6us2Bf9y4XmZIcAn6+7SQOjBvQbpGVm37moCpeOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:Reply-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=y95rz4WV4J7YaqGn8U1JR/oVglJ5uPRYUOSNgtFjqoY=;
	b=sNzo5QFvNA4uMvA6bJ/HRnLzuDYGbdRSoHclVlaxgZs4/YVzueS9QNNFzFHcFmezbIQa
	 HKnKJJRYH7eG73ZQ5OSqRxwFYM3APUuFcFLv/UUWqop+vjNf4w7GZ3uM5xaBJ1NeIfaY7
	 JA8Lu5DVgP0bteAwBSMM78R7L6SGMF9lB03uIHfjpgKlMuRgbCMt7sKi9KkWIq9cXG2R2
	 GNXKZh40ioriGguwrqxnCa63MNcDf+0cz3NH6o/7n+ZqvIf8Li0iEZnS+iCREtwp4sUXE
	 /Z1EdWJpjEew21sOQNHhn1EGDAjVh8bJOntYwQFZ5KLe6dti0zKQsETuKtdmnXHS/0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avd9O7OE;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25DB2606A321
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 00:05:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25DB2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avd9O7OE
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so18256555e9.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 16:05:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796601949; x=1797206749; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=y95rz4WV4J7YaqGn8U1JR/oVglJ5uPRYUOSNgtFjqoY=;
        b=avd9O7OEBuZyjfc7wgfo1SfON8ljGHZdWB+owCZ36iyDKsISnFQ6zC3R7mMtKPEOUi
         ok34Qe8D/UGI+X6uq0lChpYPDaYC3fHrIqgWjI+0k6cZfSS2fa87m9pwv39RoIt3rBq8
         FqG5OUoM6vzbNrgCJjOUc4rGQ5I8C+RtEJKx2Nlf0lv6E/bazgx8GUTbne747F9l0Vfu
         7GRxivOTy7idyFzDzZP/azNQ31CJIbVDJGbm0WY2dmTv2r5bEak8f13nTQr3ysrmlZot
         d1JvRA7ec6eMugc5FXwWcvkYQq8csGzJcLpgmah0ViHLo3cT4HLfuUrpy3wsV/31k+xh
         aWnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796601949; x=1797206749;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y95rz4WV4J7YaqGn8U1JR/oVglJ5uPRYUOSNgtFjqoY=;
        b=ngPNu7U75moyGLdioYT+djQZPRMTnbEfzalnF22fOEumx4WOp0T/tgSAnPTyI3/YjZ
         7eQ9/c0ISwld324dNl5fZ2h8GP7hpkNWmWDS1jjSo+AZm72p0KFtQB4w6kOJ6D+AMNwL
         RxMvA2bsGqH5DryVnvMB4RNXGTgvWZZ0dNrFOCz41iO0PY40OgVAe2uUa3Ayl/KfEdPJ
         6WJfixzwHGba4jsNU3HqgXAsGxJ3YDHrH/2pCVFV6pw/iBrRQwyHSvp+tAF1mJyThu9X
         y5akbwA/INC55m/BNFcJaojpwS2HyjMczPQSEB8CZFFcsiqEVxe3e66Xd/5DExPzm/O9
         2xtw==
X-Gm-Message-State: APuU4Z9A5UR1fYqmDzGzY2+CBdIv42u3jWpQZbnaLlKaJsiycfQqVflL
	E9M20zjBm6jMYXm3+vufgzoA+xba2bb0DDQvs1Ei68kiDdZavag80jaq
X-Gm-Gg: AZFdTZfJ7IbTuBa/sdOfgTnpvc6LZUmR0kueIRLwqpGY4oRDKo5omNn4brEASRrcTC6
	EPR+9c/pSW89EbBmrcekynhv5l2w2tczGhnvXnp4NRX0e331174GpfemoOvzmb/hy99V3xrvEp9
	0IZrzXTTRBpFg9mqj0VYpSgun56pML5bRVzgv1pNNGnRt2zg41VR1SmBb7EYAvINuWWpQVmnwlo
	Zv5X8Gs7FP57w9iQB/0yPU5dTWSu8QDSanRVAyhzR0fTVSj1L64ScIP5sQYlWd6W8uFnsDcsIFy
	+9doQz2JBQoVy2rS0ViD4nxV2i/JAY6z/3KHCsGtl6wJCD8SSkfri6jUdXWDKpeLPXoqZ3/A2yn
	vslXyjGaR/DZdpGz53j6svAZjn3vE2btY5/f1Yt1o08nmnBsnbVueE2VnV1BRR7XEjqza5/r2be
	QB9iC34AiCcfBWxPyMT6oVujFHlGzA0Cy7gcB+y0Qx4AL1G/rDGrqk/CY3xUjtYEXtM50lOPmGv
	rwafpluFtAjDt/YINr5D0YnFMo5yDMbbVMTsSuwIruaiR6Ecq8JPptGKGtYg/zwcEd942/Qazm6
	kWexlze93rwCnDqItPdmIKwsQTYXRXPC0M4womF5GM4kKemXvL8gEJydNxhJc1Yo
X-Received: by 2002:a05:600c:46c9:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bbeb8eb672mr194899235e9.26.1796601949364;
        Sun, 06 Dec 2026 16:05:49 -0800 (PST)
Received: from pevik (gw1.ms-free.net. [185.243.124.10])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea29f9fesm236825835e9.10.2026.12.06.16.05.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 16:05:48 -0800 (PST)
Date: Mon, 7 Dec 2026 01:05:46 +0100
From: Petr Vorel <petr.vorel@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
	Sreeshankar K <sreeshankar0910@gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: pinctrl: qcom: Add SM7250 TLMM
Message-ID: <20261207000546.GA132320@pevik>
Reply-To: Petr Vorel <petr.vorel@gmail.com>
References: <20261204141059.90918-1-petr.vorel@gmail.com>
 <20261204141059.90918-2-petr.vorel@gmail.com>
 <00ce2e7a-b411-46a8-91fe-b65f272e0a40@kernel.org>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <00ce2e7a-b411-46a8-91fe-b65f272e0a40@kernel.org>

Hi Krzysztof,

First, thank you for your time and comments.

> On 04/12/2026 15:10, Petr Vorel wrote:
> > Add device tree bindings for the Top Level Mode Multiplexer (TLMM) block
> > found on the Qualcomm SM7250 platform.

> > Assisted-by: LLM
> > Signed-off-by: Petr Vorel <petr.vorel@gmail.com>

> Please run scripts/checkpatch.pl on the patches and fix reported
> warnings. After that, run also 'scripts/checkpatch.pl --strict' on the
> patches and (probably) fix more warnings. Some warnings can be ignored,
> especially from --strict run, but the code here looks like it needs a
> fix. Feel free to get in touch if the warning is not clear.

I actually did before sending (I do use it for kernel patches, I even recently
contributed to it). And I verified that the ones reported are only strict ones:

$ ./scripts/checkpatch.pl --strict -f --terse drivers/pinctrl/qcom/pinctrl-sm7250.c
drivers/pinctrl/qcom/pinctrl-sm7250.c:27: CHECK: Macro argument reuse 'id' - possible side-effects?
drivers/pinctrl/qcom/pinctrl-sm7250.c:27: CHECK: Macro argument 'id' may be better as '(id)' to avoid precedence issues
drivers/pinctrl/qcom/pinctrl-sm7250.c:91: CHECK: Macro argument reuse 'offset' - possible side-effects?

which are also in many others, including a recently added one:

$ ./scripts/checkpatch.pl --strict -f --terse drivers/pinctrl/qcom/pinctrl-molokai.c
drivers/pinctrl/qcom/pinctrl-molokai.c:14: CHECK: Macro argument reuse 'id' - possible side-effects?
drivers/pinctrl/qcom/pinctrl-molokai.c:14: CHECK: Macro argument 'id' may be better as '(id)' to avoid precedence issues

Sure I could use brackets for i: (i):

-		.ctl_reg = REG_SIZE * id,		\
-		.io_reg = 0x4 + REG_SIZE * id,		\
-		.intr_cfg_reg = 0x8 + REG_SIZE * id,	\
-		.intr_status_reg = 0xc + REG_SIZE * id,	\
+		.ctl_reg = REG_SIZE * (id),		\
+		.io_reg = 0x4 + REG_SIZE * (id),		\
+		.intr_cfg_reg = 0x8 + REG_SIZE * (id),	\
+		.intr_status_reg = 0xc + REG_SIZE * (id),	\

which would silence MACRO_ARG_PRECEDENCE. I have no idea (yet) how to silence
MACRO_ARG_REUSE. I wonder if it's correct or false positive.

> Please use scripts/get_maintainers.pl to get a list of necessary people
> and lists to CC. It might happen, that command when run on an older
> kernel, gives you outdated entries. Therefore please be sure you base
> your patches on recent Linux kernel.

FYI I do use scripts/get_maintainers.pl for kernel patches.

And this patchset is based on next-20261202. BTW I always wonder what to use:
latest next tag or qcom's for-next branch or other subsystem tree? And yeah,
when I don't use b4 I could have at least mention on what is the patchset based
on.

> Tools like b4 or scripts/get_maintainer.pl provide you proper list of
> people, so fix your workflow. Tools might also fail if you work on some
> ancient tree (don't, instead use mainline) or work on fork of kernel
> (don't, instead use mainline). Just use b4 and everything should be
> fine, although remember about `b4 prep --auto-to-cc` if you added new
> patches to the patchset.

> You missed at least devicetree list (maybe more), so this won't be
> tested by automated tooling. Performing review on untested code might be
> a waste of time.

> Please kindly resend and include all necessary To/Cc entries.

I'm sorry, I checked only drivers/pinctrl/qcom/ - files from the second commit
(a silly mistake). I see, of course, qcom,sm7250-tlmm.yaml (file from the first
commit) is maintained via devicetree ML. I added the rest of lists
(linux-arm-msm, linux-gpio). Sure, I'll fix it in v2.

Before sending v2 I want to check sashiko warnings (I'll have look on a
downstream DTS of a real phone to double check ufs_reset).

Kind regards,
Petr

> Best regards,
> Krzysztof
