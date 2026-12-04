Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369520;
	b=hqysNZQg1gGGq2+TpB4ayLYMJPawsDW7WfIgLpwCPbWtN/bTYdfoA0nuSiivD/0wqug+
	 OlDU+CGrcZhbs1zT+IyoczNxzqjuuG3ukkP1s1PBpyedJD9hOAZGoPTcNlpiozK0m9usz
	 lMF943t1azbzIJvZibGbpDQd+RFeGtES0wJMXA9P2TRXBHoa5idUKzRcAeH5STjessv0x
	 VJoH9scdelc7DrmoQFijgpXekXvsyEmoREZRwkhMQmCd4P0t7cM/t2I4oVCnBm9/Tgwrc
	 XbCeifk5KnqcPXY7RN8oCec/r+yvlgZ6SgEtMF6nAC+kYysQ+12nXBT1QHO2omnerGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369520;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pZmsolm1VZJomQyG7Btxlb46BMu/HQp6oHU5i/0LbX0=;
	b=lITEbmbVHuJm4OKJZSoANxtaCm7blPC6qISZO1y47KErSlUUkcjYKMf6XDokDtBq6ciu
	 EJ53uxI4hZEMD+72Xb5nYZCwmG6BvbdOgb3XV4T4M+UQ1m5NeuPiJdrfrKxb4aRoXKk85
	 G9khJOVrhADO9ukEUGrdfuxHWEq1hnshD9gleE8w69HPinlNSKNMPGAFpesOla9WziQ4U
	 5ipc3zWBSXGRr492efOmeqU3jecxgJxex1LKTZgMj7FiiYtjrjCnIMi3YrTKqB+oCdKdH
	 0p3aRgJmEHi5Tf5yeMoWT9GWGqyhE/7pXO8/kZjkKCp1ZWqaaBscWGtZjIxpvT46k9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OvvXKMrY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UPBuXnNz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA8B606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 07:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DA8B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OvvXKMrY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UPBuXnNz
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45K1Zg1546884
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 07:31:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pZmsolm1VZJomQyG7Btxlb46BMu/HQp6oHU5i/0LbX0=; b=OvvXKMrY5gWrvZki
	TQ7ix9fEIZeIOxnOPcnQcTlOrPgFaQOa5U4sPfoxOogcMuqaJYXiw/ofCcgTTwQY
	TvUdjuxuk31+G/1Ovg9gmzu4rqgdbprIr6WF/xIu2bRO1KzQZIMy60VaODQUTiP4
	jmM5norR+CjQV+x9q21dEw/lXs7vQ7vI+SP/KhRhHLipTLZnMIuQcrU0QvpaRCR3
	kBiGnPTyTc9Thpb+ES7IBbS29bC3JZL6iOOQG/w4wvFVLhIdc0f328/yT3jHMgOI
	h3mNfSm4BVunbtoK+FJKq0+jkDQO/e0D5/eRj9O/2kPw5JEQWcnHK7HCxVkGPz7b
	+ta3sw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq8ngcx3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 07:31:53 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-946038e22f5so133752685a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 23:31:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796369513; x=1796974313; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pZmsolm1VZJomQyG7Btxlb46BMu/HQp6oHU5i/0LbX0=;
        b=UPBuXnNzCY9fZOPa5BBj9XT1N4PBYHftxCEr0Z5NvUuVIX6kychPGe7kAaGh3zfTu2
         Rp5FJHWANueiJPclC98fz2EEnexTQMFcIHVQnJNku8pN/g1mphCkCTM0dtQ8C2laRYPH
         JawbYphhSVRduu5z0vhYpiAk2bbWwLrviFH+qR1ot621I95mDhvdyw2zdJcapwKrgDpR
         euyKcQclJ2xn/F15Gf0oz4wr8B9LZajed0NIaOpJsVpXeRJH0Pim5OSvlV/88pkNSrNW
         EJO0YdY0SKG+HSPsi9kaQv0I6jdiJguHfcAnqt1EgvSd2vGY02Fr3TjLXHkOLp0+MUb9
         BUog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796369513; x=1796974313;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pZmsolm1VZJomQyG7Btxlb46BMu/HQp6oHU5i/0LbX0=;
        b=OTiUAUFinBs0AGtGm+WqoJ9DIPJg2FpbOiSqUkjQh8Ts+W5sAyUXF/0m385045JDlP
         VLd4ru2Nyveg/GJWi0f5AQybm5nJX0hc2z6Jc7cmTKc3/9q2NTUM7FZWMdY/QZ9aLKDK
         yOOoUfbSyWTe+ufCalbRWiel2UlSd1qCfWlrhc6modHSB/l7HVfC3K1WM8AUQW3CfjfV
         +nRuQ84ntLKL9i8hx3+XgcNVvA5LWa8pQtEyt3hjDcrQZUNwdfq1p2NBA6cSOI3uqzsS
         4SFIAyAiHNzsT4R6JH2FjQKBkZG6CyWai3nRhBnIuOT/hVtYpXgFssTrI9hAzXHqwxAq
         kJgw==
X-Forwarded-Encrypted: i=1; AL+hErFxQTedE455SoWP1yViz8hMA2K81LRn9NwN4CNsrWLpkB7TxJHB773DATv6oqn06ILjd4a+ckl8TYaKvQ8c@vger.kernel.org
X-Gm-Message-State: APuU4Z/AF5VXOZufvEKBP2ZWh5AiSOMQLXpOxvnibvc9loSR5zDqn+v0
	vEpgWyno8E2q1Ijpz/KDL/C/I5USWqDsYXEWdyHRJu+22J4dLjRhIjbQgzj6vZg7B+qjqmb5kpB
	nIiqh5y4omPj3FWiqBDYymNlLYyvqNS7TW0sNNFn2foyGDRdni5tqx4q08/T5iQ3bD9mo6uhmhj
	cE
X-Gm-Gg: AZFdTZfsFmIk1V2jYx9HiiuoyHglLehTSt9b/ftH7HwxEZ23H749C2J72vUZbiL3oa0
	LUHPD8mjLElwTI7LaNK5MOOyR6ljQNm++2dnjjtLPErrI76YvSdac5PtDITvKSbNb3TBcKFQAyW
	AMnqcdtNW7DhSww3pJDsnLofhU5PG1iIxWHTfiqeZt8Nwt/i7zHKAojhf2E5/ny+dkP0jRaUQNa
	Gygh9W9IDHnvmcBsreh1osxFwiyqHFObTushmVsYXTlqswxD1ujd/rO3uNuGWlysWPKKu7FAttD
	9ULEG6YAFhpXeaWr7Qj0CR6GtpNFXrA/droQAnI1Q8qqoaeQBnigA5HaqoDBaml5dUqPhQ/tqto
	d1vV/B2TuJK+/VrRJe3UngnlbeAsvSC/T0M12jn6YzCdRlGbYEbCMato2yu6jg4EbwVQ5opgqCL
	nh71gdqR+n827o
X-Received: by 2002:a05:620a:4011:b0:93f:43a4:a47e with SMTP id af79cd13be357-94a827e7129mr203629685a.43.1796369512345;
        Thu, 03 Dec 2026 23:31:52 -0800 (PST)
X-Received: by 2002:a05:620a:4011:b0:93f:43a4:a47e with SMTP id af79cd13be357-94a827e7129mr203625785a.43.1796369511722;
        Thu, 03 Dec 2026 23:31:51 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00daf7fsm144515765e9.13.2026.12.03.23.31.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 23:31:50 -0800 (PST)
Message-ID: <d3218fc4-beb3-4d92-8ebf-a832f6fffd04@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 09:31:50 +0200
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
Subject: Re: [PATCH v4 02/14] media: qcom: camss: csid: Add an operation to
 read the SOF timestamp
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-2-c271022b4b0d@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-2-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: HGYCmV6vmqZw3BSaE9La-17ge3ZZtWrV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyOSBTYWx0ZWRfX4y5i+fLPqbtn
 MBZuTZaoZNOE0fQ4IkN9CpUFV0JX/jAbWgQnbw0atn8IYwwpw0/m0Qcu7oR/MzwEua/mFq2MgeD
 rHSnf2BqRyvIN68PCYie5hCG77YB4Sg=
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b126c69 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=n8IlR8rfZ27013JM:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=azFTyTkHoo-1bBfbsA4A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyOSBTYWx0ZWRfX3bKFO6GImFo+
 y2Xz5/c6koyjDFh2Y6nrVb791MTVFQTvPlzi1lZ3Z7bewkrJTIpgeEVBDMsSIYsaM187FFH2zvQ
 tippvmJtdu4wo8rbvSCUtpizKRzeMMovPz1eCHj6TzaYALigYKuz1P1fBoew+ljnYClzA/ygi4A
 xqzrT1cJ6+RZM+ewTM2f4jtdx3mgw2N+bcply3wvSsDiAtOcMBYXSff/4oSJf/CgX6JL8oRqh6i
 qhzBJ3OM0+maUjWnNbkHd47RNGZP++vI8BmpMAkKe1Qx1U5G5JPlmMDmVoL1aVau5GE1Jjeo+qb
 kxga3vhHTjXuwlVS4H3Rbqi9xe9mXSoleZqkzJ+FbCP5HFTadBaq83OTBjy2/9RrVa+WhNjo4Ts
 51w8eY2cfTZDeLGynzlfvsrBOH6rKa0P/XUeCQ8d49FCVWqnWYk8GBS5hkdS1eSfbpb1bpFCq+R
 Myp6KiT+iT7isCAxMug==
X-Proofpoint-GUID: HGYCmV6vmqZw3BSaE9La-17ge3ZZtWrV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 spamscore=0 clxscore=1015
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040029

Hi Loic,

On 12/3/2026 6:53 PM, Loic Poulain wrote:
> Modern CSID revisions latch the global timestamp counter at SOF. That
> counter is the ARM architected counter, so correlating it with
> CLOCK_MONOTONIC through ktime_get_snapshot_id() turns the latched value
> into the time the frame actually started, rather than the time the
> interrupt handler ran.
> 
> Add a hardware operation returning that counter value and do the
> correlation in one place, leaving a CSID revision with nothing to do but
> read its own registers. Keep the result for the frame being captured so
> a consumer can pick it up the same way it already picks up the SOF
> sequence number. Revisions not implementing the operation keep reporting
> the time the SOF interrupt was handled.
> 
> Suggested-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/camss/camss-csid.c    | 119 ++++++++++++++++++++--
>  drivers/media/platform/qcom/camss/camss-csid.h    |  27 ++++-
>  drivers/media/platform/qcom/camss/camss-vfe-17x.c |   4 +-
>  drivers/media/platform/qcom/camss/camss-vfe.c     |   6 +-
>  drivers/media/platform/qcom/camss/camss-vfe.h     |   2 +-
>  5 files changed, 142 insertions(+), 16 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-csid.c b/drivers/media/platform/qcom/camss/camss-csid.c
> index 0f819c34e760e2df1aebf2215b8717521f11bb86..fd53e854454a6fc9d7cbe0c946a852a6f009cab3 100644
> --- a/drivers/media/platform/qcom/camss/camss-csid.c
> +++ b/drivers/media/platform/qcom/camss/camss-csid.c
> @@ -8,14 +8,17 @@
>   * Copyright (C) 2015-2018 Linaro Ltd.
>   */
>  #include <linux/clk.h>
> +#include <linux/clocksource_ids.h>
>  #include <linux/completion.h>
>  #include <linux/interrupt.h>
>  #include <linux/io.h>
>  #include <linux/kernel.h>
> +#include <linux/math64.h>
>  #include <linux/of.h>
>  #include <linux/platform_device.h>
>  #include <linux/pm_runtime.h>
>  #include <linux/regulator/consumer.h>
> +#include <linux/timekeeping.h>
>  #include <media/media-entity.h>
>  #include <media/mipi-csi2.h>
>  #include <media/v4l2-device.h>
> @@ -37,6 +40,20 @@
>  
>  #define LANE_CFG_BITWIDTH 4
>  
> +/*
> + * The CSID latches the global timestamp counter on SOF. That counter is
> + * the ARM architected counter, 56 bit wide and ticking at 19.2 MHz.
> + *
> + * Every CSID revision implementing this latches that same counter, so the
> + * width and the rate are kept here. A revision latching something else
> + * would have to describe it from its own implementation instead.
> + */
> +#define CSID_TIMESTAMP_WIDTH	56
> +#define CSID_TIMESTAMP_MASK	GENMASK_ULL(CSID_TIMESTAMP_WIDTH - 1, 0)
> +#define CSID_TIMESTAMP_NS_MUL	10000	/* NSEC_PER_SEC / 19.2 MHz, reduced */
> +#define CSID_TIMESTAMP_NS_DIV	192
> +#define CSID_TIMESTAMP_MAX_AGE_NS	(2 * NSEC_PER_MSEC)
> +
>  #define MSM_CSID_NAME "msm_csid"
>  
>  const char * const csid_testgen_modes[] = {
> @@ -779,9 +796,11 @@ static int csid_set_stream(struct v4l2_subdev *sd, int enable)
>  	}
>  
>  	if (csid->phy.need_vc_update) {
> -		/* Set to -1 as we want to do atomic_inc_return to read */
> -		for (i = 0; i < MSM_CSID_MAX_SRC_STREAMS; i++)
> -			atomic_set(&csid->sof_seq[i], -1);
> +		for (i = 0; i < MSM_CSID_MAX_SRC_STREAMS; i++) {
> +			/* Set to -1 as we want to do atomic_inc_return to read */
> +			atomic_set(&csid->sof[i].seq, -1);
> +			atomic64_set(&csid->sof[i].ts, 0);
> +		}
>  
>  		csid->res->hw_ops->configure_stream(csid, enable);
>  		csid->phy.need_vc_update = false;
> @@ -1367,7 +1386,7 @@ static inline unsigned int csid_pad_to_port(u32 pad)
>  	return pad - MSM_CSID_PAD_FIRST_SRC;
>  }
>  
> -atomic_t *csid_get_sof_seq(struct media_pad *pad)
> +struct csid_sof *csid_get_sof(struct media_pad *pad)
>  {
>  	struct csid_device *csid;
>  
> @@ -1378,17 +1397,105 @@ atomic_t *csid_get_sof_seq(struct media_pad *pad)
>  	if (!csid->res->frame_sync_en)
>  		return NULL;
>  
> -	return &csid->sof_seq[csid_pad_to_port(pad->index)];
> +	return &csid->sof[csid_pad_to_port(pad->index)];
> +}
> +
> +static u64 csid_timestamp_to_ns(u64 ticks)
> +{
> +	return mul_u64_u32_div(ticks, CSID_TIMESTAMP_NS_MUL, CSID_TIMESTAMP_NS_DIV);
> +}
> +
> +/*
> + * csid_timestamp_to_monotonic - Turn a latched counter value into a timestamp
> + * @csid: CSID device
> + * @ticks: Counter value the hardware latched
> + *
> + * Return @ticks expressed on CLOCK_MONOTONIC, or simply the CLOCK_MONOTONIC
> + * time of this call if the architected counter isn't what drives timekeeping,
> + * as there is then nothing to correlate the latched value against.
> + */
> +static u64 csid_timestamp_to_monotonic(struct csid_device *csid, u64 ticks)
> +{
> +	struct system_time_snapshot snap;
> +	u64 delta, delta_ns, now;
> +
> +	ktime_get_snapshot_id(CLOCK_MONOTONIC, &snap);
> +
> +	if (!snap.valid) {
> +		dev_warn_once(csid->camss->dev,
> +			      "CSID%u: Can't use hardware timestamp, no clock snapshot\n",
> +			      csid->id);
> +		return ktime_get_ns();
> +	}
> +
> +	now = ktime_to_ns(snap.systime);
> +
> +	/*
> +	 * Translating requires reading the counter the CSID latched from.
> +	 * If timekeeping is driven by something else there is nothing to
> +	 * correlate against, so report the time this event was handled.
> +	 * Below CSID means clock-source ID.
> +	 */
> +	if (snap.cs_id != CSID_ARM_ARCH_COUNTER) {
> +		dev_warn_once(csid->camss->dev,
> +			      "CSID%u: Can't use hardware timestamp, invalid clock source (%d)\n",
> +			      csid->id, snap.cs_id);
> +		return now;
> +	}
> +
> +	/* How long ago, in counter ticks, the timestamp was latched */
> +	delta = (snap.cycles - ticks) & CSID_TIMESTAMP_MASK;
> +	delta_ns = csid_timestamp_to_ns(delta);
> +
> +	/* Fall back rather than reporting a nonsensical timestamp */
> +	if (delta_ns > now) {
> +		dev_warn_once(csid->camss->dev,
> +			      "CSID%u: SOF timestamp predates CLOCK_MONOTONIC, ignoring\n",
> +			      csid->id);
> +		return now;
> +	}
> +
> +	if (delta_ns > CSID_TIMESTAMP_MAX_AGE_NS)
> +		dev_warn_ratelimited(csid->camss->dev,
> +				     "CSID%u: Too slow! SOF timestamp is %llu us old\n",
> +				     csid->id, delta_ns / NSEC_PER_USEC);
> +
> +	return now - delta_ns;
> +}
> +
> +static u64 csid_hw_sof_ts(struct csid_device *csid, unsigned int id)
> +{
> +	const struct csid_hw_ops *hw_ops = csid->res->hw_ops;
> +	u64 ticks;
> +
> +	if (!hw_ops->sof_ts)
> +		return ktime_get_ns();
> +
> +	ticks = hw_ops->sof_ts(csid, id);
> +
> +	/*
> +	 * For double-buffered CSID registers, the CSID configuration is
> +	 * only latched on the first SOF, so no timestamp is captured for
> +	 * that first SOF.
> +	 */
> +	if (!ticks && atomic_read(&csid->sof[id].seq) == -1)
> +		return ktime_get_ns();
> +
> +	return csid_timestamp_to_monotonic(csid, ticks);
>  }
>  
>  void csid_sof_event(struct csid_device *csid, unsigned int id)
>  {
> +	/* Read before the sequence number below, which arms the first SOF */
> +	u64 ts = csid_hw_sof_ts(csid, id);
>  	struct v4l2_event event = {
>  		.type = V4L2_EVENT_FRAME_SYNC,
>  		.u.frame_sync.frame_sequence =
> -			atomic_inc_return(&csid->sof_seq[id]),
> +			atomic_inc_return(&csid->sof[id].seq),
>  	};
>  
> +	atomic64_set(&csid->sof[id].ts, ts);
> +
>  	if (atomic_read(&csid->frame_sync_users))
>  		v4l2_event_queue(csid->subdev.devnode, &event);
>  }
> diff --git a/drivers/media/platform/qcom/camss/camss-csid.h b/drivers/media/platform/qcom/camss/camss-csid.h
> index ccafdbf3a9fe0c282da68ccdd04661b3fab81ff5..4925ea714aa74081a2b602f08696734b1087babb 100644
> --- a/drivers/media/platform/qcom/camss/camss-csid.h
> +++ b/drivers/media/platform/qcom/camss/camss-csid.h
> @@ -111,6 +111,15 @@ struct csid_hw_ops {
>  	 */
>  	int (*reset)(struct csid_device *csid);
>  
> +	/*
> +	 * sof_ts - Read the counter value the hardware latched at SOF
> +	 * @csid: CSID device
> +	 * @id: CSID src-stream ID
> +	 *
> +	 * Return the raw counter value of the most recent SOF
> +	 */
> +	u64 (*sof_ts)(struct csid_device *csid, unsigned int id);
> +
>  	/*
>  	 * src_pad_code - Pick an output/src format based on the input/sink format
>  	 * @csid: CSID device
> @@ -155,6 +164,16 @@ struct csid_subdev_resources {
>  	const struct csid_formats *formats;
>  };
>  
> +/*
> + * struct csid_sof - What the CSID tracks at start of frame, per src stream
> + * @seq: Frame sequence number, -1 until the first SOF of the stream
> + * @ts: CLOCK_MONOTONIC time of the frame start, 0 until the first SOF
> + */
> +struct csid_sof {
> +	atomic_t seq;
> +	atomic64_t ts;
> +};
> +
>  struct csid_device {
>  	struct camss *camss;
>  	u8 id;
> @@ -178,7 +197,7 @@ struct csid_device {
>  	struct v4l2_ctrl *testgen_mode;
>  	const struct csid_subdev_resources *res;
>  	atomic_t frame_sync_users;
> -	atomic_t sof_seq[MSM_CSID_MAX_SRC_STREAMS];
> +	struct csid_sof sof[MSM_CSID_MAX_SRC_STREAMS];
>  };
>  
>  struct camss_subdev_resources;
> @@ -271,12 +290,12 @@ u32 csid_src_pad_code(struct csid_device *csid, u32 sink_code,
>  void csid_sof_event(struct csid_device *csid, unsigned int id);
>  
>  /*
> - * csid_get_sof_seq - Get a pointer to the SOF frame sequence variable.
> + * csid_get_sof - Get a pointer to the SOF state of a CSID source stream
>   * @pad: Remote pad of a consumer's sink pad
>   *
> - * Return the counter or NULL if @pad isn't a CSID or the CSID doesn't support
> + * Return the state or NULL if @pad isn't a CSID or the CSID doesn't support
>   * SOF tracking.
>   */
> -atomic_t *csid_get_sof_seq(struct media_pad *pad);
> +struct csid_sof *csid_get_sof(struct media_pad *pad);
>  
>  #endif /* QC_MSM_CAMSS_CSID_H */
> diff --git a/drivers/media/platform/qcom/camss/camss-vfe-17x.c b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> index 4972d3ab65078387735ef2e853bf1c9c3d82baee..75f83601da8ef671d8a9f63e8df264729bf256f2 100644
> --- a/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> +++ b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> @@ -491,8 +491,8 @@ static void vfe_isr_wm_done(struct vfe_device *vfe, u8 wm)
>  	}
>  
>  	ready_buf->vb.vb2_buf.timestamp = ts;
> -	if (line->sof_seq)
> -		ready_buf->vb.sequence = atomic_read(line->sof_seq);
> +	if (line->sof)
> +		ready_buf->vb.sequence = atomic_read(&line->sof->seq);
>  	else
>  		ready_buf->vb.sequence = output->sequence++;
>  
> diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/media/platform/qcom/camss/camss-vfe.c
> index f9bd2367671f6e50c6948a6405f78b8c2b03e5f7..73320bffcd48936372a2b2c4f79b09d3575bdcec 100644
> --- a/drivers/media/platform/qcom/camss/camss-vfe.c
> +++ b/drivers/media/platform/qcom/camss/camss-vfe.c
> @@ -475,8 +475,8 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
>  	}
>  
>  	ready_buf->vb.vb2_buf.timestamp = ts;
> -	if (line->sof_seq)
> -		ready_buf->vb.sequence = atomic_read(line->sof_seq);
> +	if (line->sof)
> +		ready_buf->vb.sequence = atomic_read(&line->sof->seq);
>  	else
>  		ready_buf->vb.sequence = output->sequence++;
>  
> @@ -531,7 +531,7 @@ int vfe_enable_output_v2(struct vfe_line *line)
>  	}
>  
>  	csid_pad = media_pad_remote_pad_first(&line->pads[MSM_VFE_PAD_SINK]);
> -	line->sof_seq = csid_get_sof_seq(csid_pad);
> +	line->sof = csid_get_sof(csid_pad);
>  
>  	spin_lock_irqsave(&vfe->output_lock, flags);
>  
> diff --git a/drivers/media/platform/qcom/camss/camss-vfe.h b/drivers/media/platform/qcom/camss/camss-vfe.h
> index c37526caf9a6fc052c3f4ab4215e635167f6da95..b0921e348f2c73a5533c196400c70da187be2cee 100644
> --- a/drivers/media/platform/qcom/camss/camss-vfe.h
> +++ b/drivers/media/platform/qcom/camss/camss-vfe.h
> @@ -94,7 +94,7 @@ struct vfe_line {
>  	struct vfe_output output;
>  	const struct camss_format_info *formats;
>  	unsigned int nformats;
> -	atomic_t *sof_seq;
> +	struct csid_sof *sof;
>  };

Looks good to me now.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>

>  
>  struct vfe_device;
> 

