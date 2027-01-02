Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798861170;
	b=x/xAmMpHCkqCEunarRKpO8JVK/1mAMS3zBttXV0/2i5S4ZfQBevgyZZDy7VdnkYuNGhc
	 gf7czw7i3J0s+SkN4tHfDHaKT2ymoShDVNDtpvER8aLfb3lsbPCyk6IXwjz+SKlIRyDJB
	 Dkoh9ojDIMKpQTdH6HhjEr/VF8fIQiQ2y/KC8LIz9Mcp2k87NmvZ4nU+VzMKXhdn8El2s
	 +UW/TSvTrAbk5YoHRjqUhurQns5cBvBlGsr3Ira0rm2KKPSLaYgIn+MDy658ogv0oYG/p
	 TEvCKTo8Zcmc55aQPt+26+JXImqBMrP8lsK1QwLKMrOejVDwXqACyc/H28VRNZ5UNpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798861170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=WOGf05Kg3b32Kf6l+2To+tZ8vhgE1hugBXL0v0RXZfQ=;
	b=O88qEgS3mz20tr0Pu2eRy2Ob9B4SO5+FuM83akPEQ+RekevwCl+1T/+29AV/UbKTPx4w
	 7xsjjVm/EyDqCj3yKAPB07ke48N9/uCQwOeQKIsF1oOmHhOHGrDSiRmytqyFdsXdLUkSV
	 1vCSojHcSkgvNknvSipyCiaSak4QaLZ+lcOs66d8/rSiM6Sb0lD3b5gC43FsbS+dkvmxX
	 f6oWMdjXk7t8BcAkP98jAhgVCyySsV8e2lpTECDKCN8UD/zKaNGkI4H7Q3Uj6GIWJgeiI
	 OnD2S4Riu6R+CX/SkvysMjw0fdVVefPZJwcNUxuAgfC+9L1kgOJeuHR+vW3cszWXjlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V04cyFFa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B206C606A683
	for <linux-arm-msm@vger.kernel.org>; Sat,  2 Jan 2027 03:39:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B206C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V04cyFFa
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce3f051738eso5233219a12.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 01 Jan 2027 19:39:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798861169; cv=none;
        d=google.com; s=arc-20260327;
        b=ZR2EQEU+sDPaPKx8nSDoJA5PG87Ttt2ReIJfp7pxnG93fnNqU+PyQfLydzwPD6hHO8
         GvGR9kbpkIDBlFmPHxiBFhOJ9HrBST5M8ivJygxaMg81g9UvXrIrYOfpMqt5S047xU5T
         vFY3s3wPJBhDwlcH0EHtuuOma6SvIRYYrBPN5psorpVHAGiLQLFwv4oXHyEA6bJpy0tB
         p84PVene9HXR1sy/DgrDQGQTqdXG9P4FJ5z0HwjPJignQUDpDiU6T3SII/mcDI3U/ll0
         8DkPinTKnmiCjI5z6kRkHqZWwOFvSmEpXNp+zq2ve4HbbB5IbeidAxgw2r5vtz9821wp
         YecA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=WOGf05Kg3b32Kf6l+2To+tZ8vhgE1hugBXL0v0RXZfQ=;
        fh=Mk5dGJF9q81uE5V4rkj9+2sF+FuBSq6wo3gFzTxF/lQ=;
        b=Jm7obYvJxOO8iM8cEtMuS2t3/Yg3fC83RPpxeQTxBc9NHo+LBGzcdxyiR0xryPXgeN
         w0vpDh8SZT5zWDLC8po5A/1qkStPvGGGyYTZImpvJoNEezFznj+9rlEsjOLU0dtLqmdt
         o52Ihh+tch7Yd0plg+8l8RC8/Tx5al/3IqtRD8877V2FeZftyLsAyB+CANzbrT5woyjw
         5nlk7/R2VijxJyIcUsVS7jlYbCQYSxGVrM+jxyo8nVwrLWqARh9g1cwVKPLs5+OihksU
         JIqyLc/ZYHS5pcAbaxr+MwZeLyU5BbRVyI0ct/ecAU5mxPMBa6YWQbvz4MKpRNTR8Nof
         +Ajg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798861169; x=1799465969; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WOGf05Kg3b32Kf6l+2To+tZ8vhgE1hugBXL0v0RXZfQ=;
        b=V04cyFFauweFTchd0wfrzeXcdt8pCsHNubsFtZXptxrRsgjhRLfHyJpmqyCwGYTfJp
         uxLUgR9xTEhOq0z0UhZcovc85CbLDK3H4bwVZ50dOSbvjc+02DUTIV9p8iG0/rxRRw0j
         MPYsNBNyKKmiKRQDIs1vb96yVGQHXsag+oFOCAExbocd/wD2FR2rFoBz5TDpMbSfbbpS
         jaACz9mKnXJiQNE0e/pVmdBefp0Pi/bYVGSrccX8o7gR2WadIUzQLgCttmd5dppyo+iq
         hiLDyNou3aF9dYaCP7JO1dz8t1zsB0N5pXQk9Nudwn7orQ+PXTk9JmHnO+Pfn7myjUPv
         oC7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798861169; x=1799465969;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WOGf05Kg3b32Kf6l+2To+tZ8vhgE1hugBXL0v0RXZfQ=;
        b=z9tP0XnNV0+KXkyaHpgTUClrgcs8KVTvd7b92EbEZM570TIOYzRN6uMkh4wHS+kW6W
         EorayGOcaogrhSBq9iuyL6naLKG7rwOtsM4d0lGKANdOtXMltf0+4nSeA8sRxhzhZxYQ
         oMseS8knN5XHIRMyqUWKw2VVH4KFRPGkbti0wM3RKA6NTmtS4SXYBxqSfhl1TZAGJiLP
         DJ1FmAa84d1jnDdyHWgRpmk2O+/8WPDVxDhBx8qLi1lWSqwmqcOz5cPKbrJa/mvLkHcW
         YWdI1YH00rxz8aKNup4hkE8vlhyKmY0mfkdxlwhN2tI2weo4hoKY9Cte7LPKzstSzztr
         O3xA==
X-Gm-Message-State: AB4q+uFcmOG0IyKlovX8B4sjdYb9Ak57rRhnEsHo604KiChn9CCeR82j
	4oEg8ieTgZF7sdO0gl8jFt+kgqWfZVhlYN7MWZSrzSna8S1IoUxsl+NnR+YWNWU7A28eON7wZMg
	sbDRCFS2oc/e253VBp3lXdZPXb0BjTl0=
X-Gm-Gg: AZFdTZfdRsd0/o3QU8+CdhVeA8viBS1TZf+5FaHJV/Q8921QABg/9u97AbP+gLLtYMf
	U8kC5IKxX6jvGniV9Ulz/oS4tXMX9A80pl6NF7ERAKrzKtAhwSpDNDRszNJg39cwiyYdbSJzcga
	DQo/Sk/sauNFW8OfoFXNhR+cDqdPFIzPQWFkbwcBTCvvwLO1uQISAV7gOVKMps6+dHEYDb9WqAZ
	zm4LxiWYyqWjFUPL6AMRTDmCFTTNqfdyNVMH+AjfTyO/iHuhMWv8upZOKdroRxHmjSHv3tTbtOh
	bSwxXL4qSQfHQrpaCSWytnrxrnzFNO18ly8LJciGW61itQ6IbJuTo64b2AeiPEdfgLTOZsevP/I
	V1Wuu67EXkVM5SjGXvm7/kEa7fCoHUJf6bGZPgu5w1hm6xmDiEtPTtULT515/
X-Received: by 2002:a17:90b:4b12:b0:3bc:a87b:2db with SMTP id
 98e67ed59e1d1-3bca87b03ddmr10903580a91.58.1798861169026; Fri, 01 Jan 2027
 19:39:29 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 2 Jan 2027 03:39:28 +0000
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Edward Jessen <edward.jessen@gmail.com>
Date: Sat, 2 Jan 2027 03:39:28 +0000
X-Gm-Features: Aa3M54oPwAWbIKp_5i01IlQPMji8SL5Z1GrIoi4aAnrLORi6g0PS3WYrGaAthDo
Message-ID: <CAHh78mjoh1cf+Wv0S1ZFhCRZd4e2fHO768zxbARET3bPDbeNkQ@mail.gmail.com>
Subject: Re: [PATCH v3 4/4] drm/msm/a5xx: Use the downstream GPU idle timeout
 on A508, A509 and A512
To: alexeymin@minlexx.ru, fabricioakio@gmail.com, robin.clark@oss.qualcomm.com, 
	sean@poorly.run, konradybcio@kernel.org, akhilpo@oss.qualcomm.com, 
	lumag@kernel.org, abhinav.kumar@linux.dev, jesszhan0024@gmail.com, 
	marijn.suijten@somainline.org, airlied@gmail.com, simona@ffwll.ch
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	sajattack@postmarketos.org, dmitry.baryshkov@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Alexey,

No need to hold up Fabricio's patch on account of PR #292 =E2=80=94 I've dr=
opped
that 250 ms change. It was an early 7.3.6 bring-up tweak before our
Mesa/UCHE fixes landed, and I don't have an isolated 7.4 regression
against 80 ms. I'll re-test 80 ms live on payton and follow up only if
something concrete reproduces.

Best,
Edward
