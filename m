Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796874021;
	b=LIIvG3iES3fpV2nURIZtDLjtJ5xZfmVB+l6nSF/9LcxaOVFqZJDYDcXuXZzPFoVEW/Aj
	 Bti+aoI7VUptGnbK4MG81C/OpjPoYVcHxfDfBobD8iTmrXjgQru/BR22EwZ1gUdh6AU3C
	 zQ3aYr21n8K7iNKYjnOMuwlqJK2FJlzvIGI4+4K/MiLKl65UTJoBd0TIXfxPkYR2pffca
	 cxxTcGEV4EkjkwHpUyKx9OyzRic/mu3fIS78OYVyjGqNu++R7v131YamMnqKQqWITLulO
	 ZlbtX4dsd2pkE5T/nwT70+SSzvLHPTQG5Vfhi8oES2QZlVBpRvC5n5L9C1+4cThhddg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874021;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jYL3iqFQQpzDhjzDoTyj7XIchAVglnVMiURrXVwxv/o=;
	b=GUdp+/0lnCcTOtoq47uQEwdKyTDINR0uVWo0CC8lWLRf/Of/LW1HMBW21luGjaCvkUbU
	 xyRZZV7sKGVof2Q/ZSV2mRBJfbdMsH0DG1KBiIxZxHmhs8HzUWtmHWGFy3eVHiaTPHMke
	 Uk5H000SVEyvMwz5ekbzHkp6WDu4/MA1fWTEJ32au/fFLOU98TjmQKq2avL35BwEp8D73
	 kC9bH2SqvrzKQd9BD1nyYzmKdlX1V+aRtkEsdsHabWZuPzNaFgCVZV/+cWfKIebxPBo19
	 byGhWL0t06tF7PNJLu3q61EVuH+sgNNMZN59QM2LvhlMpr4trUQPdP9f2xqpw/T9QNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mc6Welzb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wzucg89r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C660C606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 03:40:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C660C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mc6Welzb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wzucg89r
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA24GlG513318
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 03:40:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jYL3iqFQQpzDhjzDoTyj7XIchAVglnVMiURrXVwxv/o=; b=mc6Welzba5jnEQwa
	m2SZbnzqHfdjkTM6lXG2jEipw/vs6fUNyEHR3kLncgQ//Mtngz6z39jmRo5rORlQ
	Sns4Kz2Pyfkaf8qTerOjkz6TAcfa2IW8Uh3w93qSZwakH155W9xdew1euf+CYkaG
	TjquxQUu00SH2VO54tQ4s/Yo78VStkVyHykDSI4iEMTX5yltdonXK8dY6i4xKneu
	h1z3EC8FMV4OxrLboUDZ6yTMj+PsFIGICM/Gnov2SYon84upOyjLSNIO2UEe81Fg
	9UiQCLcisZxTx9I5qu1yB2qK4+cArDEh/sQnAORR8TUJgo8U7KPR8sYQ6LS4fDqj
	RYGGRQ==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k1vmq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 03:40:19 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-6804505ebe2so16802d50.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 19:40:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796874019; cv=none;
        d=google.com; s=arc-20260327;
        b=JDCYStntA2xK+ID+j9wJk5aGb9iED6mGtcwnkEgnirrrMWB+bC+UyNA4JtDKXI4KR0
         tf4glgwuYP9+vvMokaQ+Jz+mKBa1wKhWMaAt7h/4fNSTd6Yd0xDrrkMl7c7MgM9gX2Ek
         CVcts61Rn/7zRfxfWbzupZo0/dDbiwtZnMg7uHM+cxoIYvqWlElLHpZwL4OF56knx3UN
         Sn7OxWPrskuTRrCP7CtYRVYhlS4enO3f0sx9aHAs34WSysw2frQYPMhryNVDur52CynQ
         lxnXdKOl1KLUefpZZLNfYJ3T8ZXPKgTxaEHK3kjsSLyYunAoz0bshZAlMZOagW1xoICV
         3iLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jYL3iqFQQpzDhjzDoTyj7XIchAVglnVMiURrXVwxv/o=;
        fh=zl8tM8dMYddgyHSBedt15KvZUQkSWwg/m7P3O1OWSrU=;
        b=WqkAEl9z5G0/ac57MuW66jiEHEk/PPtluWPkFCHaAoqx+b0AWOz05/9KwVjPAowFVY
         P6txcH1NWdAulNp0U6rR8rDFaycqgLN/AeVAOvmw6Jz9W7Q/004n0e7hADEal03vh/JD
         oeKF3j7+YMHqFD3V7QVbjmF/J8s1FFApb+KjQEdgjbu/ZTVjen2dxakkWHw/Dq0rszci
         cb9swG7vD69k+8SeAPZsxPtCbAOOGcp0VA/HuOM7/YjZaUZ0Qoex6oeC22GntuEPR2yM
         O6Nf9yt5AKEPFaIL/8BpQnpJLRDo4QagmD1F3MOtRgNlWAomhOhdVDHIfIffzSxMNmC3
         uPSA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796874019; x=1797478819; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jYL3iqFQQpzDhjzDoTyj7XIchAVglnVMiURrXVwxv/o=;
        b=Wzucg89rr1yn1fHmVsnvybRn0D5aUsgfC7KyIzZCP4r70FTOAuh8l8S+Ya5EbJx8Vy
         SBxghNMI1/aykaFbfmwLRd4x1oDP+Dl1EOlrm6o/174Gs3V5uk2/TJ40qcGzQCiCgIN1
         30lcbDc8jvF51cEYFyjLVLEULRslFfkamu6eClJRSdgAO4MzanQY65vATcQyiRIGazSr
         8tpcnOWd5c9lSQROF5HCPTfAfTQOM2edaklzXeGpwJXBOlpp3sO/yLXXSscN0oL6q0SB
         4VMYUodFJso2cH13Dg8PAYUVzFQvNvrVEQ/eddg6XmyDDRSmQV9D9RXfqW7F9V7ZQFVB
         USZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874019; x=1797478819;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jYL3iqFQQpzDhjzDoTyj7XIchAVglnVMiURrXVwxv/o=;
        b=wFMuKpQQ1Uhxu+3MkA2bxEd6aQ6039ndLjxUIikIkfrQBl1F3JuFYDJDMUU9bsYCdu
         72qePk4ER3a5RZMKA+d6o6b36CL2O8AkQjBgSr0l+m7GbhISusinwpfrgHSY7ZJXsMxw
         dyZ/pgex32nWQY1hPHgb2uL/zxydRtEmXxx3q4pvwglsS7yDEv/orU46Q4R59BwBCVPx
         Vji+5pv4TMup6k12blnGsl2eKEfQopNiMa5hb/H1tg0rwx2ru2hge/NtMWBDPVcPJdhk
         Z3aX5Uudct+Pit0CvZpouBzDObZEH54Mf/fwkcKc5zRHbxUcfDb82Ww3UoRUGLOx16wk
         m8ig==
X-Forwarded-Encrypted: i=1; AL+hErHToO7mH/JnW9RIESbOnlKRNw9OqWEmBk3MyLk/551saekRwkMfIAl4q172SxX5tTduIpnrkhC6qJe02oiB@vger.kernel.org
X-Gm-Message-State: APuU4Z9dn7QcQcLx5u2pA749JneCzELw4AefwPaR/hZSNuZse9oG9GA6
	K0iF8/UoswjTDCvSlSZuGlvxOwIs9I9X/iz1ZSI8IZFzlzAnNsGzX+I5PrOh/92tNWjM367NcEU
	JYdGJQ0rllFd4N1kHq4xOSTaL6/VDvV9KqG0hQfVMRQ41kmEs13jrf/Dn8XUZbqFyU+0PH+vk2k
	RCR92CSVmV2I/tsrrxwmGQ+SXUsHEp+aS/fu4ttR49rKk=
X-Gm-Gg: AZFdTZeqtjnyBbD1zTOOjo9Hyc4QLyW+GUxjWX/AF9Hsk4xp1VahCjKjrEUQoPD9Mkv
	wVgr4nsG9arHOgnpAaRrtk2JGJjujS4wJGDCATL8wy4fHIRvheuGd28vxRWqKLS2x0NzZERpRTw
	ZmvSh1e6wV5+9uhcmDuCUkx/ysETjf+GgEkKw71sP27iRFbCBwFaXWCbtPyA==
X-Received: by 2002:a05:690e:400e:b0:67d:b155:883d with SMTP id 956f58d0204a3-6803cbcdb8cmr788928d50.16.1796874019142;
        Wed, 09 Dec 2026 19:40:19 -0800 (PST)
X-Received: by 2002:a05:690e:400e:b0:67d:b155:883d with SMTP id
 956f58d0204a3-6803cbcdb8cmr788902d50.16.1796874018728; Wed, 09 Dec 2026
 19:40:18 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-safety_fix-v2-0-4412819ed6ef@oss.qualcomm.com> <179682044002.3307.1803714194895910268@kernel.org>
In-Reply-To: <179682044002.3307.1803714194895910268@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 11:40:07 +0800
X-Gm-Features: Aa3M54po6J1xjKtDHal5a_9xWw27t_vyjjnkYZPtiJrOi-4m3D_hDGY_SQRWX4k
Message-ID: <CAPTcHHR7HD6MtxYezKkM4ck5P=yOiobezYPi-ppxkDODEA74-w@mail.gmail.com>
Subject: Re: [PATCH net v2 0/2] net: stmmac: Fix regressions from dedicated
 safety IRQ support
To: netdev-bot+sinfo@kernel.org
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Suraj Jaiswal <quic_jsuraj@quicinc.com>,
        Serge Semin <fancer.lancer@gmail.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: HvhW4XqRydSuJwHdDrXNaHlUt6vgQbGW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxNCBTYWx0ZWRfX/MYhA3e4n9so
 rzmkAi/v39byoE2VcLSe/5eY91ZvrKw25hR0lnzHrtjhNedisYvFuPna874fKlVYsQPOnBxy6pQ
 +iAbgfPO6qIv7Q8f3i3pKj7/gqEF7SA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxNCBTYWx0ZWRfX6/ZbmJ49d9GK
 C4toAPIx1vo5O8U76wzuL7eXipemjMElT6/KmVuVxMzHgjftfuBhciavIgK4VxwAd+qQ5LRs+zr
 8E8ynyXKo6kdU1JGBNTMVQj3ZGdeuolv9BSwjMCzGjp8cfpeI1H75uHd4o2DVBOuFrivK7ytPGF
 M8UPirr700BSQs1viXXrVgkQHXqka5kPRCw4oVvn3j6KdwCmt90SFQ7k9I2iMyaXiAGBIgXs23o
 TQ3TNhHQQ3LzSFX/Rbi7Lv4k8o0K2m8TgdyEQouP4q3UEwk6eO4J18zK5SOGnZFLxx3/m2oW7Oy
 oyOmIL+wtGJ9ii4OBTKihVfjG3Uyo83CNdDwa5ASkEUfMuEhFrfMpqPgbgomEocYj5q2GgAag2e
 uOs39KUs+f4dOT+pU37iAOblJZEd4NdNF6JZHyrBT7xdryo9Sh7hzYkCgtK05QnZds5wAoTH5ET
 RFZtrF5VJEfySaF+uRw==
X-Proofpoint-ORIG-GUID: HvhW4XqRydSuJwHdDrXNaHlUt6vgQbGW
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b1a1f23 cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8 a=lbjSeJNqdIihyryeQPYA:9
 a=QEXdDO2ut3YA:10 a=yHXA93iunegOHmWoMUFd:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100014

On Wed, Dec 9, 2026 at 8:47=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.
>
The DMA reset issue:
   Hardware: Lemans 8255, Monaco 7255.
   Reproduce step: Mannually trigger fusa error:
     devmem2  0x23040CE4  w  0x1
     devmem2 0x23040CE0 w   0x81
The safety irq storm issue:
   Hardware: Nord 8797
   Reproduce step: Loop reboot device 1000 times, device crash (caused
by safety irq storm) during boot randomly happened.

Best Regards,
Hongmei Xu

> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
