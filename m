Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123352;
	b=ZIcSOv6SxumqTSTH1J1MYTRvSzYOzeTk1/JLC5YtGbNtaCMEjSVzNG3BkFWQVYNdLDRZ
	 C3y17TPZliTyxL58NxSgxiJNPUDF7BKUYiX0jbfs4GAEvvDPWdx1ue1ieobiOT5ue5uqA
	 qKw0ncBhvWsG0xZ+oSAF1nGLA4u/wkbfM1sWGSd5YF1oSrV6RGkDv/WahO9Nqzhzf+oX/
	 tbxPAibpo3ILb1GikriKZFqzZfmFDmYgPbgmmF5lB/l/B2YL/s57Gy57lL7K5Znree+RR
	 7pfyZTxD47tmlJ1CLY55LSDD+Eh7chmDoJvQwlRPSuU8A7bG1/KauYV6GFgO495Qd9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123352;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wxwgkjz0Af4gY7/S9VP+PXKf4Ty+I6HDYp8SeETwA3k=;
	b=sFrd60w5LfAtZfbXWWRcxgtYZJ7ioQzwInp4y8nGgkjsVFLJreQVf9tq/wjOpzRaBYR9
	 CJlcoOeG2OS5bxOxsp9dsQVpN8k2vNsLWPZWCDg4nAMyv5SoFDkqUeO/XuUmfZS57n+9X
	 XMUwL/uFbo/2+0sul9yetiaIxkc177jggRzuqQUnLHtOOFPxLYSGF7eo+EbpsC+uu2BIl
	 PSZnxW5ttJTzl3FjWArE/BkMhie/7/uX6+HquBXAQ4KxDAUyZiFOe0VyCodZ6HpzmewS8
	 MkqPEl1G8S/6Xl+0xhvGDjAnb6o5Pskdf1QeqfEpZCnqE5Mu/U6Z66nQHlPr2/gWmMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dEF6ic2x;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WSMdt5n+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF32E606A32F
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 11:09:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF32E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dEF6ic2x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WSMdt5n+
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQU5j2313635
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 11:09:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wxwgkjz0Af4gY7/S9VP+PXKf4Ty+I6HDYp8SeETwA3k=; b=dEF6ic2xP0wf4gEz
	CzOE8RgP9ypCksyEsqV3qfUcd/3O690jxr6Y5/G9TWNCcuDrbQELQTbQPNhIB+Hl
	T/80uxsScnIMlOw44iNmW7yT22UfapEt+8jaUNSeS/boFKKv4eGyUEU6vSxKdjI/
	N9nGvEmKiOF8yCxK9cBazyNuBuNsyh+4f+8An2rHnmUj1rbHClgqSFL6DoVZLIPg
	2+QLgl8E8zKlBJhDywj7P0sE6ISChWmnbI8mQHOSXIjZ4pTM2sCtFsuqxQRkGCtN
	XAw/RIIlyn326rq1OYowJam7ZqyQdA8Mp5lSoRqKggT6R37Q8A6M5vmRQRXe4azL
	fkrqBw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb620qf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 11:09:10 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f3960dca5so98384085a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 03:09:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796123349; x=1796728149; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wxwgkjz0Af4gY7/S9VP+PXKf4Ty+I6HDYp8SeETwA3k=;
        b=WSMdt5n+4eRvb2mYzaWuD9ojlBbnawx2km5sPd7m+bm9iGLorN4Em+znOJaswtRgGZ
         5NmTnnESkB2KQzlX4chRp1VRwE41rlUkjsNUO23P+zgkl7ZEEMjF/EOHdk3UZaYBPIoc
         dp8eQN3HmVo6Sll9AYLNm8V9Te8HYUwT8ZYN3jJGjBykxYZIjMtKaKNAwNYJvWLkwwkg
         UQOkhW5wzm9OyfT3RdgOlImsvnBvosUd04t006jGxyATBZBI8oPugAInscyWUS8HQmPs
         QNL5ym6RsrAdBeqM05GTtMhh5BpPVfessYeYMN1UGZzdsjPQokO2ah08G9N5wJgKN2C7
         7EkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123349; x=1796728149;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wxwgkjz0Af4gY7/S9VP+PXKf4Ty+I6HDYp8SeETwA3k=;
        b=LXOmmX3sZlnhrPxVDwESufsLAdxYEUyWRzUmCwbRxk8HeYOsjkdCvm0gL5udWsoZcx
         9ibVisMlQn179HJYUdYJxCtSBWc0JOxrHOJR32Hz+zC/VpEQbvktjLBRWP6BlsvQKH2g
         sJByo+JNSV6l2OJA8UUfEc3JHyZQFdGvek6bWBbVv4VfGVYuXT+vbNx7iKSMUS1nBfBJ
         tDbSEhSsw+E8Q4YT3ggxxeNuXwBADKXpy5uRwdK1MMkGNsoIGguzrO/PWhTB3Kh4BQ0Q
         5EbFJNyLWQQDq636mOGNAxEWhEZbWcZgUq+EEh7s/UmUNFCU4Q0B5Prkjl5eO0z5J482
         PlgQ==
X-Gm-Message-State: APuU4Z88XkKfJuIzfNJdNqyM6CNjjXqrvER79Z8bSgHTaji0IEY0ogKN
	Kfxp37WJkkTfyFNXLGChpuT9CMklfyfCWDennik4o2U5oIU1XFQWmEUMg5mPGdNww1YEufDPid6
	/qHaP2bF/EaSrmqHhZLtx33V9MQbonTmCn5h3bbUjpzxshGHBAWh7KxEk5W5C+GX31Iab
X-Gm-Gg: AZFdTZd7r0SxlLWX11xLx+trQmr3a0WdiDezIrUqgx2k3y9U0akbIvNYgScakrMo7Lw
	32h0491Sr+XvdXeWrQ7bgXWFPGB3eLv3NF7Ed7zImzk7zrq5LQGYY/PlgmIEWgvqblS1utpe8PH
	+hXX2+z8Ujjh8abGL9d1t882PacxQ1jsbiNXEueKb5bzS7TdN6RX6pKTK0Wan1Un0IyocFF9lAd
	+gJnfDqYwW4nSh3XC97400QDj6ezFTBJtB+XL78C8O+l6QHYahdDgeLzda06DMN4JHFx3JPsUnJ
	s2iu5esBZG+7THZhEqLxucam5hGAvcfxzS682HRbrAHhFAKh1Z9nvEJG1Wpy4eswlmRp29kOxZA
	HSKN5Zb9oKdakMMhe5h0J2FDhMviXVw419lEGrUQm4yua9r8k+3KxpHtRL2nPu5LEcTcdbw==
X-Received: by 2002:a05:620a:219b:b0:949:aa1b:1243 with SMTP id af79cd13be357-949bab2c992mr7022603285a.5.1796123349106;
        Tue, 01 Dec 2026 03:09:09 -0800 (PST)
X-Received: by 2002:a05:620a:219b:b0:949:aa1b:1243 with SMTP id af79cd13be357-949bab2c992mr7022598885a.5.1796123348671;
        Tue, 01 Dec 2026 03:09:08 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc73d3sm1240050066b.64.2026.12.01.03.09.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 03:09:07 -0800 (PST)
Message-ID: <ce316693-ce9e-4b7d-add5-f220ae1d8e37@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 12:09:05 +0100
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
Subject: Re: [PATCH 2/2] power: supply: qcom_battmgr: Don't limit the input
 current of chargers
To: venkat.yadlapati@yahoo.com, Sebastian Reichel <sre@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, Joonhoe Kim <26rote@gmail.com>
References: <20261116-vantage-battmgr-v1-0-7b59157377b7@yahoo.com>
 <20261116-vantage-battmgr-v1-2-7b59157377b7@yahoo.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261116-vantage-battmgr-v1-2-7b59157377b7@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0NCBTYWx0ZWRfX+pbvkDDn3BJP
 9vogF4rSXicZZ0NkmRrHKIhoIw5fJ0lgAxokfNjv86gU6Ia0A1sdwM4bkT2HTtFxB3UJRFgQ+a5
 T82dfuKsFw+oLZ5etsTvl2KQgGF/hYs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0NCBTYWx0ZWRfXyKAq6e8dl7OA
 2efThElkZF+egnf61isHhsfFLwYhLEd1uW5dPFCfJr58zjPFJWg2TMTyHAfcf/9Bi5ep7APXjKv
 WCQPjDnOfTkmUvRUTzWFGmEEheA+fI2K7FcDmbcUYcxuVbiprdi/Bs3d6fKqXagRX+uwBniC3Dd
 CtB729/CW2ZLgERYajGtiA28AAlbYW9erTKfqosTnrX0yz37lvxfy98yOr3DlMlgxoxGKQ6F4GB
 X9GwEYKWMc+D0guT3VU1t1amocLqoIgtIaLReoamtQcZH2td8znXb+zdjScR0YE5mjjvP48WEJK
 vUY9scvCcCUbU6OOkjqSNcrACwisiRIJg69V2iK3xLmsHPeV/r+gX7go+pZnNBwkmpcRQwM9nH5
 Y5qtkv+MV/yXSqaY6Rxx7MigR9+JAVXEu4xo+S1X9tbCGWp+nqPvl43yBN72EDKnNgxAmuzj5oU
 Qy5EHKGNp3+JNBZhubg==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0eaad6 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=CjxXgO3LAAAA:8 a=TWAdF1c_HcVIY_oOpawA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: biszIHaFG5WzZqyD3gXxjzWzTJmTnAPa
X-Proofpoint-GUID: biszIHaFG5WzZqyD3gXxjzWzTJmTnAPa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010044

On 11/15/26 9:20 PM, Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> The input current limit of the USB power supply is meant for the current
> a USB host grants, e.g. after enumeration. Like the downstream driver,
> only apply it to SDP, CDP and USB PD ports, so that a dedicated charger
> is never throttled to what a USB controller reports.
> 
> Assisted-by: LLM
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  drivers/power/supply/qcom_battmgr.c | 18 ++++++++++++++++++
>  1 file changed, 18 insertions(+)
> 
> diff --git a/drivers/power/supply/qcom_battmgr.c b/drivers/power/supply/qcom_battmgr.c
> index fde9704d0acd..db117cb64a17 100644
> --- a/drivers/power/supply/qcom_battmgr.c
> +++ b/drivers/power/supply/qcom_battmgr.c
> @@ -1152,6 +1152,24 @@ static int qcom_battmgr_usb_set_icl(struct qcom_battmgr *battmgr, u32 icl)
>  {
>  	int ret;
>  
> +	ret = qcom_battmgr_usb_sm8350_update(battmgr, POWER_SUPPLY_PROP_USB_TYPE);
> +	if (ret)
> +		return ret;
> +
> +	/*
> +	 * The limit is meant for the current a USB host grants, e.g. after
> +	 * enumeration, like the downstream driver don't let it throttle
> +	 * dedicated chargers.
> +	 */
> +	switch (battmgr->usb.usb_type) {
> +	case POWER_SUPPLY_USB_TYPE_SDP:
> +	case POWER_SUPPLY_USB_TYPE_CDP:
> +	case POWER_SUPPLY_USB_TYPE_PD:
> +		break;
> +	default:
> +		return -EINVAL;

msm-5.10 doesn't allow SDP here. What's your downstream tree?

It also has a provision to reset this limit whenever the psy
type changes

Konrad
