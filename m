Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438350;
	b=r3J9W78U6SvKUlN8NI0LxIfqGKYnTERXzEGhnlsjTqNDXk0H/iK30eCcMGn3M20HWeAJ
	 Hh5Mb+Pc2oRXZDxgpjGyT91V3uvEsmSlje+5IedEkupiHupc5g+6RQgMOb4YXh2rXo01z
	 Wc/TQyQQtOLIzuPX7BDAM1KjGUcV1TFibTMM1NW9bfQkjfc3AB6f5mUxQrxlfsIVwd1eH
	 uiZd335jfiKjal3AR//47Y5ZjSVinC9KpnPhiISekO2eNivvPWYKQG5l5yROYNyNBbzoF
	 5Hx0WnrF83/Sn916tQZk/EA7HrTwukhULHY9DZeAfWd52/81tFQQG+K1kR92UpIYWrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438350;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Z5g4T6g6iSOObxiKpDuiQ2mZYWz+Lrr57W9v48/cbJo=;
	b=R8D3eI/eNlx62z1VqoSzRJfgc+WyHE24ezu6ZdhaP4V7vHHiH/PSjCv+yrsNhqVpTOTv
	 kTUrB8X1zzyMJREBFFDeO8Kh9TE73ND/FS2KUrbAAyk8bAds7Xu+YiFkKrZYGGsVT5ouh
	 hrpDIiVIDYHI1NGcgvoQqrLEclXhd6IpcgKUjneyyFmd6xvn9hGKm0WH7TbxJ5oG7UJJr
	 cKfuMFyKM+gQ9gvD+41rpl7/dAw1y+UT/SYVCz+OCYXgOEoHLkr3UxVg15i6lfQ0RFQmo
	 HxlcmIf5vrkkji2CG9MC9/TBOCqseXanJkDd2Ffi4EMI6cKEnATnF5t+b6IPcMEIV2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JKrDHo6e;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="CNpW/ZQQ";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C4C1606A321
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 16:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C4C1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JKrDHo6e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CNpW/ZQQ
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpMaH831887
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 16:25:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Z5g4T6g6iSOObxiKpDuiQ2mZYWz+Lrr57W9v48/cbJo=; b=JKrDHo6eKnkSwcfK
	aKJ1BV0Ej1mLFBwpdqsYAD8CoOIcoxCb3lKpnYXAAxjK/GMd2kHEYnO/N49r/CCY
	3tDU8IFo4ANRunDlNaWhukEof7n4ZkPU7znma0jzCIV1vz4Nycketw31rSEzW982
	2TlS+3nV3hAd5za1mfwkFryWwquS/EVS/tvWtJgb4RI4UfGdf07oEbrc//Nm25JB
	qBT71cYG2NZIqqwpBArOTBCG3Ph13KRu8IiuiISjTpkHqC3/uRlmI6RfF3vOKmZQ
	9HD0U2Rdv/jcAcXbrgBxZmoTmcj3aiXo7tL1ADKsrzQ/Id5kOQ+S+hpgeovznL2J
	X8Hplg==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0hpxq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 16:25:48 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a17e55fb16so37213241.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:25:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797438348; x=1798043148; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z5g4T6g6iSOObxiKpDuiQ2mZYWz+Lrr57W9v48/cbJo=;
        b=CNpW/ZQQ84emZ2Yu5bMtG9JTsNSIvp44WKVCzc3plKvPm+VImLJ1wUKIqQ3fFWp3jn
         3y1/UgruJbsrUlIhbTDAGxJPLYC/i8WKUms8imdYKQKbgsgRrjmDiIwhBvzRTCguCHxf
         HSKwS66WxTnE+xH7CMon+jBf3oJztf6ZqE4NCOXX4RDB4vct5XqfZWc2zSy5mN884gJ4
         kMpjRJNK+IjhYFNJ7xx0YBjrYcYjXHqx2X4/CwJir6ebnz0JYDxzv1HK/aoJOK6p3aRV
         HHX0DpfdetGNya321w6CG7a+VjiKwlD1XBNQgrfCjUvrUYDT9GaolpFHcJEZYXJjrcqL
         Ryqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438348; x=1798043148;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z5g4T6g6iSOObxiKpDuiQ2mZYWz+Lrr57W9v48/cbJo=;
        b=p+RgLxeMzcLaCVcApfy//N/zen9xJxF+DV53Wp0MIguOJ71UTn7uQyCyrxvlIE4bs3
         g7KLaHHb7XUl/IWrg2ZiO8/9/0r8N/KNGZac9MVnhIC8Fpd/UGTaCxMZKJa7SVH4sSEK
         7tww1zH3dPMJyoZ+WH4Rz2QXJJuSsK8CA0mIMHmvxj3ZmXnJuLn1hJoOTZzTpr292A5N
         /nNv7g51Cxqtm0r7cQOO1xAVuCGhJdWXLFHH+TNDGzOHQpZ+ebWlcqP1HppfJdYdhGRs
         oRV12tszi+lHx26FeJohUzAUtt+2Kq1WXgAPmnANRkrtYsYcPmS4Lq8lkcGJ9chpOO5s
         dfEg==
X-Gm-Message-State: AB4q+uF0Q0OTUtll4I++EZsYsaybM5e5CHdIhWROoER8UXlbE0+lfGFI
	3Khi3orIsUFj7/qQ4p06b6uwtTEwtR4vAugzCVAfSyfKtBYXQ3cJxmYQXHgCsGHn0qkZtk10HDT
	It+MULDsYeRfGsYFAd8FMhgk1T6o2QvJD33J6DgnxamCZC7G4P2Nbr4a0CYjC/utlP8Y7
X-Gm-Gg: AZFdTZcebufS2ZtXtpN6P6XC6BccCyG7ZbUtAcpodnu20ZWQQvmWh9fCGHkKvNAI87a
	hn2KjQ71c7X98rT6U1PfxziqgSiZiGrYfWmnu4X0B6uTzkZNcyqjJdAd4oNb7wiQn/monKc2QCW
	d/483jWq1rdsQ46tItb9ex0PycmvbPYFJlikhDtNxozaCYxc5oIIcrdyrtZ+C/NKt0IMi2qQ0co
	WxCZSMGJM1Oul+MXusCn54m8gABQqm7QGXkDZXhc9RltOs7thMukeldjg5LQ1E1Y3FPvqEkCe6p
	pJlSh3lowll75ugHkjCMTan3q46p1cVCSGmGVpJXqCEenTdmnu9wXsWg3DxqDfSz50r+Bc2MVrX
	zjYenpUpXZohx+mhr66opCmCdAZ5HDV2AzCb9Np36uMHUSNP4b9QG7eo4bxdZ3b1hF8JW/r/nHT
	uHW+l98Q==
X-Received: by 2002:ac5:c842:0:b0:5f0:2fda:7eaa with SMTP id 71dfb90a1353d-5f1ab68089bmr1886521e0c.4.1797438347626;
        Wed, 16 Dec 2026 08:25:47 -0800 (PST)
X-Received: by 2002:ac5:c842:0:b0:5f0:2fda:7eaa with SMTP id 71dfb90a1353d-5f1ab68089bmr1886474e0c.4.1797438347048;
        Wed, 16 Dec 2026 08:25:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90830sm95815266b.14.2026.12.16.08.25.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:25:46 -0800 (PST)
Message-ID: <abacf2f9-cae2-4341-a2c8-51c6e4f626c6@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:25:43 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 3/3] soc: qcom: rpmh-rsc: Output debug information from
 RSC
To: Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        "Raju P.L.S.S.S.N" <quic_rplsssn@quicinc.com>
References: <20261130-rpmh-timeout-debug-v1-v6-0-72c91b569a26@oss.qualcomm.com>
 <20261130-rpmh-timeout-debug-v1-v6-3-72c91b569a26@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-rpmh-timeout-debug-v1-v6-3-72c91b569a26@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: maL2DJyzh9qykoeDie1QLNkoS87oNXnN
X-Proofpoint-GUID: maL2DJyzh9qykoeDie1QLNkoS87oNXnN
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b22bb8c cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=LpQP-O61AAAA:8 a=EUspDBNiAAAA:8 a=e0IqhY31oWvgP6lPKhYA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22 a=pioyyrs4ZptJ924tMmac:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfXy9B0PntnMWcg
 MRAFxXoJIWyAC//zTp24QxJy8dnYFQabVtsV588wL470VYBsgEyhfsnFWpUk8tN+8UykOnf6UQB
 K+Mm4Q66fu6id68L+HtTaa4cO4uTAgc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX3BWdhDPgMoHv
 dxvVLM5Z72g0/njlQodZmRl0BPWkgf3gdPbKwc8MSsbiom+iHPE9pEkM5pF3YKkflYH2LuSMQfq
 KDUIbToiYEHQtW4w0p53Ck3f5KCvIPLTVQc9enlK2OGNocn5s0K12GQBSj1WEXsKxrZlBF6T1DI
 sEdSEHbDBQyWRu4JnHeDx8XuHqCbSTDHzwc/uG9t1WfutWSdHLBW7HiynNLHqNVYWq6AeHysEMq
 LNUd9pwt6PUr76oDnOFULo6qIj2Y6aUQHjrNajcNRgRo60QZZ6nEeKmYMIyBJov8lZ8v2XJ79yd
 oUkcg2DzoMmN13gGY6A1NUBXO4Rg8v/9JeZMiBMmpN1VBpz/hIVcobhLn+XAvYVAsaztDJwAXMV
 iZIOpMFg7c34IKCvnJbhENGik7Q58+fbHEy4ucH2OLZxY54CTzQOCajvh3TkJUTr8ZFrKLM8I8R
 5FPWrjIoGBKev7H248g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160065

On 11/30/26 7:30 AM, Maulik Shah wrote:
> From: "Raju P.L.S.S.S.N" <rplsssn@codeaurora.org>
> 
> When an RPMh transfer times out there is no visibility into which
> TCS was stuck, what commands it was carrying, or whether the
> completion IRQ was pending at the GIC. Add rpmh_rsc_debug() to
> capture this state at timeout:
> 
> - Iterates all in-use TCSes and dumps per-TCS control register
>   state (controller status, AMC mode, IRQ status) and per-command
>   register state (address, data, message ID, completion status).
>   The accelerator type (ARC/VRM/BCM) is decoded from the address
>   using cmd_db_hw_type_str().
> 
> - Queries the GIC pending state for the RSC IRQ via
>   irq_get_irqchip_state() to distinguish two failure modes:
>   * AOSS firmware did not respond (IRQ never fired)
>   * Linux lockup (IRQ pending at GIC but handler never ran)
> 
> - Reports the completion object state to cross-check with the
>   IRQ status.
> 
> Store the IRQ number in struct rsc_drv to enable the GIC query.
> 
> Wire rpmh_rsc_debug() into the rpmh_write(), rpmh_write_batch(), and
> rpmh_read() timeout paths so that all three blocking RPMh callers
> produce the same structured TCS/GIC diagnostic output on timeout.
> 
> Signed-off-by: Raju P.L.S.S.S.N <rplsssn@codeaurora.org>
> Co-developed-by: Maulik Shah <maulik.shah@oss.qualcomm.com>
> Signed-off-by: Maulik Shah <maulik.shah@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

[...]

>  	ret = wait_for_completion_timeout(&compl, RPMH_TIMEOUT_MS);
> -	WARN_ON(!ret);
> +	if (!ret) {
> +		rpmh_rsc_debug(ctrlr_to_drv(ctrlr), &compl);
> +		WARN_ON(1);

FYI you can do:

if (WARN_ON(!ret))
	debug()

Konrad
