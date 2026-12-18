Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797587690;
	b=dBFC4GsgkNy27u3NsWGjUYSkAMF6YNg73u/DQ+WrSge811mJy8uisbnwwLnzADhnu1JP
	 xAvLQi6VVaTrJHiJ9CUuUxnDKqQxlXmw/VreEPE0BEVrtVZknIh3ObCZJ3R2+lclII99/
	 nYBJapQwDiwfw8qmI228V/Y7HxfvFVCEJqLJo5CRO3A+zVdKoq1MAqVer8KYlZozCLAW7
	 xhT31ndY9JII0oVQOYPDRLgwk99RTg/orK+NHreBYpr8znavqcPPEXTOTGYhV19Ae43Gb
	 oAa4JxXCaGzU5IvLYNpVprujaxIwxSgI0ieAgC4Kw5sdzZ8JC/ipDaPocqgwuaeV2Vg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587690;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EeTyawpJZlDUinkp7ha2iiqcv+jDO5K+2j3v6LKdRuY=;
	b=AJ5Ae6tTPx8kNwXE1sld0A5GHiU6O0e6MRqMKYCX/8hSurMMEbMM01vZi9s5/wtxybsP
	 ZL/ZsdsDvJqACOnZ3AfcntwPaSfFdlIrYANmr7gdAVXlYL8TUuCIKc/gyZWwFF7El13o9
	 qtzflSJ/9UIDB75Gb9zWKQwGk1cgjQIm//hVO20dsakAMwMW3XeHjOKDOPhWJAFzJHmOe
	 EckZLWTd6PAcHzcmfXj/9mO7e7QlDQREXQQZr23HHPD5bt3yiLwABZyreduXkhtk5cJ4o
	 WCpqbnrUu6Q5/mQlCiCesU6TYnx0FJ1dmV93Bks7tSCCJk9sFXQO8l8jUCM8kXBpr5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XrJdAtEs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RwIx3tEE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D272606A32F
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:54:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D272606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XrJdAtEs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RwIx3tEE
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PtNM2852081
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:54:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EeTyawpJZlDUinkp7ha2iiqcv+jDO5K+2j3v6LKdRuY=; b=XrJdAtEsJQdyx4FP
	+J8JP3dw8pjeMxxhw3Zv1A07qk6SvXxvoXwn1HFjPF+S37QS+3H0qsHKeL/sAXkd
	rolOfuKMXBxK4oLUOyljM/zEW6Vr3dFruGD6IHixKFwMsyUplHZYWbht1eyL1IFc
	HznwCOqttZ45OTWzZ590CyVMSAEadoMh1WgrDEhQFGjoC2mKICnHXQyjEMfhCbs0
	z6Vg8gghqcKRk9DGHn+27UHK1XF5/EO1vyV92EexUmSVvlmAFVDk30RAyUtNewoa
	wyXowqz+XLdwlmGZujlWs1iQuQadNQ7g9DCJ8Dna5WEIpydgRZP+u2mNfkX738xo
	4YGz9A==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8tpx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:54:48 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94960131b4eso379203685a.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 01:54:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797587688; cv=none;
        d=google.com; s=arc-20260327;
        b=oiNmkEG+LNH0Ifr7J9Mf9CqqzG1SDIKp0T3keE59Z5fzEDpS3T5lul3CZpGrHmBKe+
         eikx69puV3ja1/UptULYkguNEHWw2mf68wV0DiPB7V+UzvPqqfsnm6E+Et9SIHPa6tH/
         MgkjGfF7vUOv0+52k2Ct1Rw3iEL9WG+znLb0gAFNK8aVVk7UOPQX8hKcJ4SJy0t2SHgp
         x9bNvtq+u0yBANA90/9FJmtzd3mxNlks74INImx5wceQnQIZ3Ui+nPT3Gs+dKEPL3v/4
         QUTnRfF1nvTNSz/fnv/8JhBqQcl6Y5V690v8ItCKHqApnmS2bU8SfgiOGl1JnXfM8XET
         CaGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EeTyawpJZlDUinkp7ha2iiqcv+jDO5K+2j3v6LKdRuY=;
        fh=+iTlit7qgbDr9nU3Lql9meYkGpsGdP5C2b9Pt5rzpoY=;
        b=M4yfTB1b72JsrSB2ZXqAji0BfMRftituMY5cKbExWbqA+NzRCDqlYfODEyTU9w7XTx
         dpdOmqSw70GxfFb6PEncYNf8HXKS/aN0fy78F+zexAI4olm4gGaPCUTmbcuOuHiv7VCS
         +9pJZQ8Wo1jN2PaEDNErlclflh3RuM4k5goa1Jox2FsTmAJ/WfoDOXB/f741BWcY99PF
         4mwIW0BNU3l+FD++7sSuQL4X9pRxRbXZgovQtUWZRRBweg2YjsCvx7vhVh4cO6U3EJVL
         6oB6gNNKmQutGJ0Qj4aIzW4SAYrXPnNGJJdifpuc5FchPAdcOVx/IdfIzMEx3F/NwCKW
         HU8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587688; x=1798192488; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EeTyawpJZlDUinkp7ha2iiqcv+jDO5K+2j3v6LKdRuY=;
        b=RwIx3tEEWkdbk2gg8Cw1vLubvfl87obmvV1XYm4ygeRrwEeX/k4u5BvDn+tnaxEZlf
         L49LIOQceuq7Afm/l65PdI4Ni3FtlzurVa3L/QLduKSDa/fxVvQwQxRrc9mj/jb+dcxA
         uXyMb6TJdDzY6Sx0ZyIRmc0Tre5y691mjbHhAynfWfMk0RGArQ17MfpgdeVQeUFaAfnM
         B2KovCPA70t1ALX+v+Zh0KOYjfaz8dt7GLXG4M4PKqixXr0ktCHmzH9hYYkOh5ctHBdv
         1RnztyQIH+UQYB++eA8SFTLepBde5q4sX2S6p6CqYh3c1tIqBMLEDXp0ab9sa4JriGLi
         tJBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587688; x=1798192488;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EeTyawpJZlDUinkp7ha2iiqcv+jDO5K+2j3v6LKdRuY=;
        b=RsV0TeT/ffsLisWwDaKdXFsl8tfRuJU99zHyP7v+z9WZNjg/On575bW/v5yhzsCesp
         rOujjj0VfVuEAOPXc8zaa2dbaBB5GyIJ2ZbFqIT9tialNszgOWN/oxd7ts5vhckkz+w4
         OjyXulgMM+AKHvwMsj1qQgHoc1ycPaUXnrpremVlnAVem+D9g288p6r92Ukia90rKUmK
         CXfa5l7glAaP74jcJxanOhiZjFlXtx0rXLHT28q856ONAbMO+1sHI879mz9QA8qGvBmH
         Vlyeq0hiCEGJBQyKC3YsG0hhNa+ADNAgtdHAdPDDeB6Ac1N0jfEaZi8J8v/y/T2XQ/fJ
         owtw==
X-Forwarded-Encrypted: i=1; AL+hErHwIhcyJEjozLwh3kQXQv/jlHRkCWGcc5NUwLMA/wUX3JjtsQYvAawIHciYIgspJwqgSqAyOBVlPnSOp/LK@vger.kernel.org
X-Gm-Message-State: AB4q+uHwrHkqK27HbEDywi0gr6BEdA0fRd+q9+hqaUIaK+lwOxl3KSTN
	A6A1UvyUQRGhGDCkYuZnSmeAO+cFDaUYB2j3E7mVXKRdpDfVxqBxX1dsR0bcNDLEM1mSBQnIMtt
	5C8ChkyZ3OqfbJIFyBH2K6OXxoqiJCQWpm+9jOn7DQ9cMBMZNS+7C/KAYD7FyHrQc0NaqFYunoe
	Qfq2lk3n1JN//K4hvDPlIQpnzYhLntOIRKxBRkx7ll5Co=
X-Gm-Gg: AZFdTZc5ByysRwUAT9fMp1OWBy7vhKd3Hq9Y2qGNXDMt+0Voq0L44JUPc3HxWNcn/Jj
	KOrPovDZhYiCq+WHbzOdUDeT/6AHgj6Pa6/uK9ql2keoVXiYnHoGdVd02LlGh+7rLnWPWjyaC3D
	G+wmx5V9FvgVwt5YnIRbh8Y2uOqsaLoyhFABR1PdeXO3t+p5voftW7YLwrykEr1Jp4dZezNRBvv
	4sKTrvI8q8rvuDVh17RS1Uh52JZ5pQc1/sgg7PI2J6FH4tUc75HDP/sJOv8Qo0lcEwy6ijA1zO7
	UO94tkN30P+Jxv3oA4oe6US77fY3T+gDRXJchmY=
X-Received: by 2002:a05:620a:8c85:b0:949:f895:1845 with SMTP id af79cd13be357-94f1374d8b2mr587572885a.74.1797587687614;
        Fri, 18 Dec 2026 01:54:47 -0800 (PST)
X-Received: by 2002:a05:620a:8c85:b0:949:f895:1845 with SMTP id
 af79cd13be357-94f1374d8b2mr587570485a.74.1797587687167; Fri, 18 Dec 2026
 01:54:47 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-vfe-fix-v1-0-fc08a3869f4c@oss.qualcomm.com> <20261218-vfe-fix-v1-1-fc08a3869f4c@oss.qualcomm.com>
In-Reply-To: <20261218-vfe-fix-v1-1-fc08a3869f4c@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:54:35 +0100
X-Gm-Features: Aa3M54q_ggqamFAJq4VzrHf-86n6h7aLM_zeUagj9xRKWAXrB1Nbhf0OkJEkpbk
Message-ID: <CAFEp6-2kDO=05vCEhm=BBcQtba_njzwXHMC8-g66sfX=DeBmxQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] media: qcom: camss: vfe: Fix out-of-bounds line
 lookup in buf_done
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Depeng Shao <quic_depengs@quicinc.com>, Robert Foss <rfoss@kernel.org>,
        Andrey Konovalov <andrey.konovalov@linaro.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: wFvioEGEUndOmIlN7CWE1_a1bUecXtZV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXwRnu8rKiKoIY
 z/7xV1rHpUa6Jv93xwEF3RPYIzudO9yb2O0pwsFsRwXok9K0PV2Vsd7oolLUSNbAFa3ImbNFJT3
 Jz2olXVpJT66HhrSNw0dAkzU+pV7/sk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX+ttxtBYxRM4v
 VxAetgh/E1X2TjAHrSivYsqsiPOqS/gwl5dfW3pMHQub7rX+CIaqTuwWu8llJcHWk1smTsTcJKa
 /3VvwxMjIe7Je9EPNJns0V3Bqlwn50cuiVqdvgFEjDZI681ud9qfQ4HW6RL3um+ukPZYbKmd+yO
 9kUyPfAQMWtKM2QhkDWt7U9kldXje0htQ0le5mK8+5YosbMB/bo5YD16SMoNVARdfL2zg2p3Cm4
 C5ItZaz1qI5WW/Wk7FAQsuayPdOZMLEgi15Nv+HCM3vkkdCZP5O/h87392hYtvxlda1zOIyLaXO
 VZEzZOFBja85HBz7h8sKGMXRso29S3gX3yf0jlpimHMUYLCTJ6Oei50+R9e3c6E9I/HIClF2IXA
 2krwbZUgS30wM8xVYp15nhllJiX55F/bfKXlrU0JVT2LZCq+9GCGpA8fnja5CFMPPr+WrhRwRCj
 GEOvx4KOJh1NagvDC/A==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b2502e8 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=Qvl6eIKdKd7qciIbI_UA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: wFvioEGEUndOmIlN7CWE1_a1bUecXtZV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039

On Fri, Dec 18, 2026 at 10:15=E2=80=AFAM Wenmeng Liu
<wenmeng.liu@oss.qualcomm.com> wrote:
>
> Hit the following crash during stream-off:
>
> Call trace:
>  vfe_buf_done+0x238/0x270 [qcom_camss] (P)
>  camss_buf_done+0x48/0x60 [qcom_camss]
>  csid_isr+0x230/0x4e8 [qcom_camss]
>  __handle_irq_event_percpu+0x68/0x2a0
>  handle_irq_event+0x4c/0xc0
>  handle_fasteoi_irq+0xfc/0x1a8
>  handle_irq_desc+0x3c/0x68
>  generic_handle_domain_irq+0x24/0x40
>  gic_handle_irq+0x54/0x140
>  call_on_irq_stack+0x30/0x48
>  do_interrupt_handler+0x88/0x98
>  el1_interrupt+0x38/0x60
>  el1h_64_irq_handler+0x18/0x30
>  el1h_64_irq+0x70/0x78
>  cpuidle_enter_state+0x294/0x518 (P)
>  cpuidle_enter+0x3c/0x60
>  do_idle+0x158/0x2c0
>  cpu_startup_entry+0x3c/0x50
>  rest_init+0xf0/0x100
>  start_kernel+0x7c4/0x7d0
>  __primary_switched+0x88/0x98
>
> vfe_buf_done() reads wm_output_map[wm] into "line" before taking
> vfe->output_lock, while vfe_put_output() clears wm_output_map[wm] to
> VFE_LINE_NONE under that lock on stream-off. The two aren't actually
> synchronized on this field, so a buf_done IRQ racing a stream-off can
> see -1 and index vfe->line[-1].
>
> Move the lookup below the existing VFE_LINE_NONE check, under the lock.
>
> Fixes: 10693fed125d ("media: qcom: camss: vfe: Move common code into vfe =
core")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

The same issue existed before the move in 10693fed125d, but that would
require a different patch for stable.

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/media/platform/qcom/camss/camss-vfe.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/medi=
a/platform/qcom/camss/camss-vfe.c
> index 3225174c063eb1b351d00d6f369c0c5c80a0b587..58fecb33fffccfde92c7459a0=
b569aea615b3e9c 100644
> --- a/drivers/media/platform/qcom/camss/camss-vfe.c
> +++ b/drivers/media/platform/qcom/camss/camss-vfe.c
> @@ -432,7 +432,7 @@ u32 vfe_hw_version(struct vfe_device *vfe)
>   */
>  void vfe_buf_done(struct vfe_device *vfe, int wm)
>  {
> -       struct vfe_line *line =3D &vfe->line[vfe->wm_output_map[wm]];
> +       struct vfe_line *line;
>         const struct vfe_hw_ops *ops =3D vfe->res->hw_ops;
>         struct camss_buffer *ready_buf;
>         struct vfe_output *output;
> @@ -447,7 +447,8 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
>                                     "Received wm done for unmapped index\=
n");
>                 goto out_unlock;
>         }
> -       output =3D &vfe->line[vfe->wm_output_map[wm]].output;
> +       line =3D &vfe->line[vfe->wm_output_map[wm]];
> +       output =3D &line->output;
>
>         ready_buf =3D output->buf[0];
>         if (!ready_buf) {
>
> --
> 2.34.1
>
