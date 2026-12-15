Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797343027;
	b=ooG1Yift8xISHrc7Nrq/aoVFoSHvT9bfgMJJdthNstgi1PRybOoFO9H+20xKwLYWLQC6
	 7yI6UcjtqlRX9A73b97jnaXbpj6ZMYfkDIIhnpDhwCkWiSuye8pLVqMi29BvIUWS1lJHP
	 ySbz+wqM366Zj2+57o/zORkzGnPqGe8Ii4UgJ73MIciZuU4C3/V4gsxNC4/o++YvHYtcd
	 InzNL4Z34juJergaH+UdjA/dD5PMnZZAZ+Aflv6x+e714sdDlKS/BRUSh+22XXDJDT4A5
	 ftVVEAsSpG8vwTC14ZLaxWeGLKpXWvzj27RP1ZqRPyM3az32OMetwEGGl7ghc/zJ7fQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343027;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kNEWbh+wRnu5ue0O1BrsN2jnxCW79FvJ3bItPhQE5kI=;
	b=APmM2hztRzi1dXWBdWjY9vllvyGg/1ch1P4Ix+2ZLQylfytFq65jgSW60mlX6+KVnvax
	 hj7LOqcScHzjhpbg7UcuZ1+lOsG7PIf2DkwQaPTw/+0QBJQ0tTyjBdhc6Xvs2iIAjLsOx
	 85X1qrqmldpHRJZb/dmoDXgLUdX0IhTw2yRYRpqVZvaBNOSoiNXt5yeGIfYwaCY7NwEmU
	 n/AV0Kokf0mgbkHHMWQEmKYLsdMgmjA8L1S3wX45s2noSrwApCnD3cny5b8WAN4PZqSog
	 enQusWT1WtScsoLwSAhF8McJ/P9xUMMxoxOt+cvVquucEXg1eVg9Acv1vEW9l68Wifg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SWouihHI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YPyN+yFt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B995606A689
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B995606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SWouihHI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YPyN+yFt
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1Zku1263505
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:57:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kNEWbh+wRnu5ue0O1BrsN2jnxCW79FvJ3bItPhQE5kI=; b=SWouihHIyC0uH/mB
	+OFc5b5m7J7Cmrv8rYGqtUNFnWos/4SL/k/W6OS0sRiqOZBwdbM/FkwNOgDhEH2E
	sGFSN5XOz+UBRCJcQ7zgE8JMT97J3j3s8SGcmsK58pdHwjZkXc/5xYHOVTvZP6kN
	E0abG51hrh+LI+zeAiXuHGatE6cnFrF2Pr/KCTtQG+GjLRGEcVNOcIvNsPV1ZDaA
	8DotVxGZpJcLWHUZIlzyIGwn1xfCxduhp98EcdoKXoWzmrCE7NJduzItPZiO+rFs
	PEQFkUxkNXNplK33uoP4uTGDsE5XSfGws3AKnZZQRRBopBAtv/MJOThIyKdJTdit
	cmku4Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf34d0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:57:06 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-946038e22f5so206170085a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 05:57:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797343026; cv=none;
        d=google.com; s=arc-20260327;
        b=Ey4v/0jbGOVGBH7njmDcxQQfPcUmymSOw9dT4EVLPxzev9Wkju8DJEiF/p9drjXpO7
         j7wfvzP5ZY+Qpguvwm1bQodWVko08Wa6FfLEIdQj6te9NakpB5LjL8TGPTvBt/8eo26m
         JKpwuqICg0horFGdlHL/zSPjrM84pjZvG/aZcgptg9X4x4ThAB149PGLlwIc6ebTDTo1
         rllbpbLH4B8VeuszKPy/lBgrwy0OjqbNsFeIJLD1fzn/slbKR9G2/76ywKJWjAd5QGxj
         TTql8bQ4T8NrWwS8ymO8B7ERYLL82BVvN87apkUMLrX/KO+c/8VgC2z0vXU473UzcQGx
         e9oA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kNEWbh+wRnu5ue0O1BrsN2jnxCW79FvJ3bItPhQE5kI=;
        fh=ydTHqLjQluOuYOmt0k0WeWaxEpN8I6RY4XU1pFl2wag=;
        b=TRpAvRvII1inc0T6WQeE5HZtBhY26DXWaWASfC1Bqb35k8sNpqmw5JS7QtIyCSvcmv
         wovC2ozmR/k0XjxBbX208Pf/OHdinN7yijjgEOSVYr1FDd80SOncGnLqBPoa2XOGwEZe
         8muJtEYPGefatMy9gHyansmv2cnnZ721gfCB627UXU3fodTzO3CU1ilUgxCZoh7qjV13
         UmaByqImLsutjW9BX4184l5AE2XzRu43V2XefrYD53Ij8OOcwjuaErHe41pAuadMShb7
         C3RNo8x/tYRDBcVfCpuEBOtsEQsNFfrK1It2I9qXVWg5zuXrP1QUyiKEnzdXySrS5DGn
         Lksg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343026; x=1797947826; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kNEWbh+wRnu5ue0O1BrsN2jnxCW79FvJ3bItPhQE5kI=;
        b=YPyN+yFt4eey6eSTdD5BdHCrDcoEISe2no+CRnEFmbasSZDF7D+xdOBQo8PCFRAb+8
         jkWW3H10xlmrLm9KVyGTkTtgz2TWRIRiUEuDI/Qe5MOZPkM5jCii16ClN6QT16sjAMSZ
         AVq7ntZgcfhHWOLYG7ImWUGpWsRH1uUFQPzYVVw+3u3SR50dFi1BeDHjmgz/WYpj1x1z
         vZIuvWUaN29EhNusiNoDv1aAhWfkO/KIIIjzbhUkSy+Mx74OyFwdlpwWvtAHufEge6zQ
         eY6bVDTUvunbi1z8mi6ybJYMNidI52ckBmXjJorO1IKpczpCxyVEaSWV5Maj4BqUbzSs
         1svw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343026; x=1797947826;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kNEWbh+wRnu5ue0O1BrsN2jnxCW79FvJ3bItPhQE5kI=;
        b=nY/ig/XipXR7V0jf4aXasrrLR3jklbqCbarUd6Fmbh1gOllFA5+5gmQWQ1247ez1Hq
         CKt5xuomrNDn0g+lG+ZOXNO29IMTK9wTKmteqPAAXgu4SymOdO1XSLGwhRDW5MXixU5h
         Fd3fv/PuxFmePYfiPPY4y1/vgwFGULcrsxmQTjVX1PdrWhZs+VB98dv4raX19k/xm0NJ
         SZe7SuhESPDcwItr3BCrLgkuGpWL1MkhD2vmb0vb9FcDcdOLyVFO3XBzlLouDwXZXm/O
         cq6JSviNeSOlF5RtJsAY8+AGxwdqdknyomvdBSLvxotB3lwZbkKK6e3AdSWmVTnr5DG3
         noKQ==
X-Forwarded-Encrypted: i=1; AL+hErHJ+Z/HVBXN3k+DsBvJAQKPTci0+FAim/VCZxHXNnS3sYH8qx5n9sbxv+xFHxIU0LjwS8dqUGs/YqRozobp@vger.kernel.org
X-Gm-Message-State: AB4q+uGDF5UJ9+aauJ/Ec+gUcgfCvVeP239vT16A2Yvv5LNzM+tIdjGZ
	5prv6fnshD5ts3fNkQUCNd3nCoBXJlZpVon1T+IrRsJTXUQa4kY+c+6u0cOjfgEsmSizP8aaVym
	QamRhNGZWOasgsPjRsj/nDT4N+f7f59enOPJum7TC7FiyQAKMhHbnio6wy/k9M02A82Z6+Bw9YZ
	ZeKjaJz/bmxe8UF3f98+MzvSv0V/Vf8iWG/8RJFbVWCz4=
X-Gm-Gg: AZFdTZe0BLoTNemKLKfXf5bMCgkEywXuz9CbNuQh5mJN6tFgixp0gnu6m/4F+63at2C
	Q2syo5sr2CQ4wR/Gkp8tWZ7lmlC+WhbGnIETzsNQ4oaGLILoCUanXlp/xSsYtxT5IoQV7UD4VW/
	wH+8dYi1UO6P3YIBMfrxb9XpMsIErAb9ENUagOcjnKMWi3a8RB+BQ8FRrawNI5cUTLFswg/bMo7
	6cLsVWlcLNowyhDzZ0XE+CUF8m/SkmvS8Xwil0XieZpAdZhGUAQ89YZtsc+Oxn+tLFdKmZEsrFO
	0+Ci08bLWkxsUrsKYmraukTFqZlDTNA6j7lBqNg=
X-Received: by 2002:a05:620a:459e:b0:93e:c12c:f148 with SMTP id af79cd13be357-94caea9090fmr414649185a.82.1797343025824;
        Tue, 15 Dec 2026 05:57:05 -0800 (PST)
X-Received: by 2002:a05:620a:459e:b0:93e:c12c:f148 with SMTP id
 af79cd13be357-94caea9090fmr414643385a.82.1797343025252; Tue, 15 Dec 2026
 05:57:05 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-camss-runtime-resume-cleanup-v1-0-5a262995f188@gmail.com>
 <20261215-camss-runtime-resume-cleanup-v1-2-5a262995f188@gmail.com>
In-Reply-To: <20261215-camss-runtime-resume-cleanup-v1-2-5a262995f188@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:56:54 +0100
X-Gm-Features: Aa3M54ri3mwGYk4tynS6t--ljqoqhbu3VBLJpOAMvbZry6_UpAYQ1pk0803QLGk
Message-ID: <CAFEp6-2aYfLewS2YrCz9YKhf_4mZUedpVRoMhaexBd5RoY1R6g@mail.gmail.com>
Subject: Re: [PATCH 2/2] media: qcom: camss: Suspend PM clocks on runtime
 resume failure
To: gollusciolorenzo@gmail.com
Cc: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: CZ6e8CPh8qhg-HieTtTQPUMBc4eJVTuZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX1RdIfItqTKKn
 kz5oKcKYfeSowy/Q20fAoAzTtPhVu9Y7DCpfh7hBHl+dIRVgTaEQEy8gNb59+zu97F9OeEhDNLH
 4l6TdMSOSDIa4kBWvss/pZ8KJPMcwXOOcmbdX9JL8jjMLEqNvzR9X3EvXIADenWh2I713Ok1+Pl
 aBno0wMffBc7GV0wjN5E1RM89SEhrzW46DA4+BTWhB7beqw49fQubgTrIYoa5CR2Jd6tq5hebPY
 fyn3ynsVFppioXFrXyAUtiaVvKKlMF4MWbjWNzOxqy0RDJPrPSq0lCORIZFin+GxBNgDedeyJI1
 3HCxHr3fZnzqlyHs0dVDFcxVfaRL3Dkc5VPiskTY+xUVZJj1jtaUF/cWW8OCKArH2QyFqAHlZ5U
 Pg8Wa0KmTXic2NUAkuxEuwgkh3CTkQ==
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b214732 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=ECIv0Nutbf0X9qXfpXwA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfXy5dF+G5RM68r
 N6XoFp4zlNEaOI7PIipWXvSw5d2XcpNf/10DFEfU9PNXe9ak3Ga1o/lDshz8SPzJBfV5+95fqPP
 VX9Tf8A74RBaqQo53reEmKkcOlX21Cs=
X-Proofpoint-ORIG-GUID: CZ6e8CPh8qhg-HieTtTQPUMBc4eJVTuZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0
 spamscore=0 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150055

On Tue, Dec 15, 2026 at 2:12=E2=80=AFPM Lorenzo Golluscio via B4 Relay
<devnull+gollusciolorenzo.gmail.com@kernel.org> wrote:
>
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
>
> camss_runtime_resume() enables the shared PM clocks with pm_clk_resume()
> before voting on interconnect bandwidth. When icc_set_bw() fails, it
> returns without calling pm_clk_suspend(), leaving those clocks enabled
> on a runtime-suspended device.
>
> Call pm_clk_suspend() on the error path under CONFIG_PM_CLK.
>
> Fixes: e4a73365ec8c ("media: qcom: camss: Add PM clock support and integr=
ate with runtime PM")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/media/platform/qcom/camss/camss.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/pl=
atform/qcom/camss/camss.c
> index f0125792e..09949434a 100644
> --- a/drivers/media/platform/qcom/camss/camss.c
> +++ b/drivers/media/platform/qcom/camss/camss.c
> @@ -6540,6 +6540,10 @@ static int __maybe_unused camss_runtime_resume(str=
uct device *dev)
>
>         cpu_latency_qos_remove_request(&camss->cpu_latency);
>
> +#if IS_ENABLED(CONFIG_PM_CLK)
> +       pm_clk_suspend(dev);
> +#endif
> +
>         return ret;
>  }
>
>
> --
> 2.56.1
>
>
