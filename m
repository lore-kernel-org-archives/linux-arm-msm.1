Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797053024;
	b=JDZKzrOZQq/11m6WQ5p1D7MnZsUdGtmq3FwDvj4Y56n5OGp4osUbEGHAtPP/DCe/xbDZ
	 SC3y8AO1q0BptXdCsh2+B16xwlgheD1sJOChvPDd7owCAmLpXeqUPB/f5Ts19A+7DWeQU
	 1C/uee64KXQyQ6mpaNgwaXSA54nl+zJocx3GBu8JjqXTnLrU8z1dw5pZ/r7IUtr2LVtN2
	 VYgd9CFdBDzWWq4ffB5BpIaCDO95LD55SX8zpvmwtc+eASJc3r+6kZRjsc3CPa1wA/kfx
	 1BTMrUy9L3fzztk4yIuH9TRFhC89Jxe4q9zp5k5/2Fy9e1wPhdyZAB5KvQXY3r1Mb2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797053024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hucunF2JNfgXcO0czS5sEM4BsJvNgIesqiHuXPyQskc=;
	b=sdiProBaHS9PTy+dc/kiN+BGg6ys9rzBbF3KnEg2nKpKaaPcHTto/HDiB5XwBceyDMED
	 QFGMaqkJ5ZeCpEGkBoNJTAzy4XfL/QXNFam6H5Dt2pSi0lqatzU1PfAvfq0YQgb8STuDi
	 OmXdml9ZszTSkW+FUDf02rq3GcTHHAqQ9fDaeViD7WwQsIHQ1GD34S6BVTSanIdI/2XCU
	 NHWMrkYOXp5VK59HexNtGxoRh//qEoS4RNdMjvLL5LQuV/le5iupVMSTPeOIuNUIJuaJg
	 6wiGFVZ/qZaLgaTG+wYhquV3kBlwiHpLp9KkJl66nXhdTy1kt9prewwI95wpbtQW46g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="IJqBLR/w";
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85DD7606A327
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 05:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85DD7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=IJqBLR/w
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b83df6b9baso751892a91.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 21:23:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797053024; x=1797657824; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hucunF2JNfgXcO0czS5sEM4BsJvNgIesqiHuXPyQskc=;
        b=IJqBLR/wHAsj1skpSB36paZlmkDuNbP2/7ZsuhRUxRi+KJ26H5DVHqxKIuYSdSWZ0G
         E7jj2iYAk+xgW8dwYfU/sLH+IsmK+zZNVU8xaDMfvtl2pAY3dJpfzXc06HYyY45K6412
         4O76xWSE0yzhqKSOyv1N8gsvM25Kr7wMMSrB8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797053024; x=1797657824;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hucunF2JNfgXcO0czS5sEM4BsJvNgIesqiHuXPyQskc=;
        b=uLV6BvrimsRNWlpF8RlWFjq0AP0Fo5KECgMJRkDvTxRp6H39l+T7f5KXYygsjE0QhF
         0eDazxeCTyCufxXs0vTXT0lBUmsqRzk6DqsMhX6LDYkkWIJ9phPIIJamrQOMfRqgtYdA
         7xQnPGvR2gdBee1vb1kCD1PcgGeiy7BOdQ3oZHXv8R6lzjlKA0t0ClVLWEhHCx8DP55F
         3DX411LtXXcdrLbyxZfmxMzA+XLQNd2V6b8aMacIe1nwLVSW6/nNErpQj8CUq5zFE6wO
         un24qBqjSnVcqeGQFUrwwjn3KHOrcqzZ6BgSb53vhR+696caS382tgB5fGw7GRskOwsj
         230w==
X-Forwarded-Encrypted: i=1; AL+hErH3w251jeHygU9T1fOmkQ13XFVE3cuLaiDoaaLs8nlNFAk6Dt1xHt5COdLvXWs766AlyDqVYP+P3Ubc3C6P@vger.kernel.org
X-Gm-Message-State: AB4q+uHIETsKbNPhyjIZfASo4pBmnb55Y8cyKYEXldwqIdOyLqosVYEH
	uew92pAi8hafj+Bo8P4RiVBVA7OuQyM0TYypmzx3QQvi3vzKpGIbnwLaciG5NEJbzpZjKCcwFjI
	t4so=
X-Gm-Gg: AZFdTZfgygdr3csUEpvf2uABjKZN1IEjh12x+IBBzjtuZwTwB2/CGDshLnA4Hz/B7xQ
	882I/4SQdPQTCt66iNtTk0/NkU6yh1YOqVcgnlN8zIrJofuGm8mffmlNEZ3OPqu5+HrgPYYquIK
	SDEWBTOsT63lB3OdFfn+hunJPY35HQcHkQo+/ev0G53O3PLfDEeWSnxq79UliGgi+yZ2e+CiNVu
	pAtEN++YHvHxL45PWbZCZqKOr1aQyKWX84gMqihReTxokQNgq4kji5whnzX3DFxQDD7N+OiSJiL
	7KVKLZpDLvWHVE+4vb913gv3vWgrrpehpPjfqg95is3wsa99U0WjOzLOsxiouZs4afsA/YGZHKv
	kkud+EX52dhezAj/OQIFE5dtEy0JIsT3gYvOel6zRGdkThYJVSaSWH10AWMhwku7438NcoiPhhV
	YhaQTZ3UXg8mrBQG/eGIkvkX7oosU3pFKdB7EFHMxN8g07bExqDQ9HBTH7a8XYwdwAz1D/qhtNl
	oVBdb82e+G7qbsRwyJY6MX3kBSwRGBZ9z3SiBhohpFEvMPAaer1UuMXXk8QCj4P1VsVp6ARwIaw
	o19DHWUej7As5Jtmjn9zozty1XA3uOXCrynC5HaaSlgVBcZq9uk6r5pTN5zbGvY=
X-Received: by 2002:a17:90b:4ccc:b0:3b4:916d:a141 with SMTP id 98e67ed59e1d1-3b8ba8a7b7fmr4094815a91.67.1797053023932;
        Fri, 11 Dec 2026 21:23:43 -0800 (PST)
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com. [74.125.82.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9910f5sm31310815ad.37.2026.12.11.21.23.43
        for <linux-arm-msm@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 21:23:43 -0800 (PST)
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1651531c88.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 21:23:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHVM40W8rdDgW6SIUC/ZWuSgFtI0E3D3zGri5gD0CcYMGxRMr+lg9t/WYUNFyi4CkSFQGP0eq3EZ1Lp1WcT@vger.kernel.org
X-Received: by 2002:a05:7300:d508:b0:387:51ce:d2df with SMTP id
 5a478bee46e88-389e36532f1mr4417710eec.26.1797053021480; Fri, 11 Dec 2026
 21:23:41 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAC=S1ng-ckoz7bzZ9dmhTedywigfSNVV8FH7FANMfM42Ka5ERA@mail.gmail.com>
 <20261212020031.798079-1-liujianfeng1994@gmail.com>
In-Reply-To: <20261212020031.798079-1-liujianfeng1994@gmail.com>
From: Fei Shao <fshao@chromium.org>
Date: Sat, 12 Dec 2026 13:23:03 +0800
X-Gmail-Original-Message-ID: <CAC=S1ngmTLsz7fLk4BVjWW+_VMA07nZeOBJOu9k378TpKZrtYQ@mail.gmail.com>
X-Gm-Features: Aa3M54rBFImIToUdZont4Cf2j2AXiQxmy4YEb-6ZsRykoqBkTeetwE_gEnrfNOk
Message-ID: <CAC=S1ngmTLsz7fLk4BVjWW+_VMA07nZeOBJOu9k378TpKZrtYQ@mail.gmail.com>
Subject: Re: [PATCH 2/4] usb: misc: onboard_usb_dev: Add Xiaomi Elish keyboard
 MCU support
To: Jianfeng Liu <liujianfeng1994@gmail.com>
Cc: alchark@flipper.net, chaoyi.chen@rock-chips.com, clamor95@gmail.com, 
	devicetree@vger.kernel.org, dmitry.baryshkov@oss.qualcomm.com, 
	gregkh@linuxfoundation.org, linux-arm-msm@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-usb@vger.kernel.org, 
	lujianhua000@gmail.com, mka@chromium.org, rudi@heitbaum.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 10:00=E2=80=AFAM Jianfeng Liu <liujianfeng1994@gmai=
l.com> wrote:
>
> Hi Fei,
>
> On Thu, 10 Dec 2026 11:20:02 +0800, Fei Shao wrote:
> >> +#define VENDOR_ID_XIAOMI_PAD   0x3206
> >
> >Use VENDOR_ID_XIAOMI instead.
>
> There is already USB_VENDOR_ID_XIAOMI defined in hid-ids.h, and the value
> 0x2717 is used by Xiaomi[1]. The keyboard MCU is Nanosic WN8031F, and the
> vendor id 0x3206 is registered as:
> Hongkong Nano IC Technologies Co., Limited[2]. So shall we define the
> vendor as VENDOR_ID_NANOSIC?

Oh I see. Yes, please use _NANOSIC instead, since that is the actual vendor=
.

Regards,
Fei

>
> [1] https://the-sz.com/products/usbid/index.php?v=3D0x2717
> [2] https://the-sz.com/products/usbid/index.php?v=3D0x3206
>
> Best regards,
> Jianfeng
