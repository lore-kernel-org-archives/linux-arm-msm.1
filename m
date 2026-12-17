Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516537;
	b=bzNOLfnT15c9O6nz0Khwda/E4Yu1RlSGEm472wCda1xwe8JJNu0G8hgq8gPDyNrlrQbd
	 hIcekztKlMw22Nlh/O/3Lqslifb6adrAa3yFWnQDes5XdS8OpLgo5VzngopMrwB6u2qhn
	 /nov7T5wNCXFs9IpY3+MGZeBx9KUaD8FE++/6bqhUVhnfGUTvWd+gPpCxvQg3M4KQDeKt
	 fadzjvA5Lv0PKO9DgL1KsDVKOBLTj2uyFJGklZPW4GHxDUWea39s2pdgbW2qvnCaXpIbd
	 81JNkbnkql+Q7MdgJoZjh3c4scMMYGZmwGogCdlU1yKIwny1Q4uP39EsQU6gUqaQkiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516537;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iQs4FLphT1rKys/F8+lYEBBSBvawE1cGDm0mRgu61fQ=;
	b=ZQM4tyGLZZ4TOmfJzcg8WhMENFZBuVF+EUVGcUeIx8tVjGax0mR/hCV4dARV8ALJu78S
	 /x+LF1w9z/c9hGORrEtoTfLALnFYjYqTFWMt102+3O8smXYUvbJh/E3z8X0MVdAO7+Jwu
	 HfIY/j/ftOmkO90DNg02HqX142RnDeqd8o+HlmG/G1wredSehUD4MmBA28ETTm4HY9QfE
	 5Y3xFyji3ABfnZcHONrB9qFgdVUzIyypuRlYdpKnd5qKIF3KIMpxu0EpratiWzoRzLXXq
	 ziIiXhYCtIEkq5rcVmxV2HjYg2rR+iOWD8FeGg3CQ+raQwrKdrmgEvCaIr1G0i0SwNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iplBlMpu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ftJg63Fs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F45B606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:08:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F45B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iplBlMpu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ftJg63Fs
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQTls109740
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:08:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iQs4FLphT1rKys/F8+lYEBBSBvawE1cGDm0mRgu61fQ=; b=iplBlMpueSoajLon
	Xz6Q7AIkCCfy9UIYoiJAi+sm3UI59FJ2M8LovoRPWhbDmNko7qqeO3Mu+cvThUfl
	NfDVp1wBpIX5dv4C2PsbVDlj/APu9EK/ghU0JK62jIdQXq96T88Dx74xG03+kWd5
	JqTLc53PkpFa64TpLAeXMRlum9r1UJq8IJeOVewAgJ/bv4R3X33rWreH9lHEjV2k
	tbcc1D8CFiapZhpAwWN6MFwRqeNi35Dq48XnUEgZpFn1ik1U5esh+AwkILJHOTdH
	rD6dW+1KzH2qVQxXpLNbOZn2Jbpww8dtxDyWvAt6mzhZNAm5LBqKsyBUc+201NOt
	t3/efw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s0r3j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:08:47 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-530cd3dff25so1827791cf.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:08:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797516527; x=1798121327; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iQs4FLphT1rKys/F8+lYEBBSBvawE1cGDm0mRgu61fQ=;
        b=ftJg63FsAkneYzgj42Llrw8CHVU78yLIqGCe1IK7c0GHp0cW2LSNSaRFqZSPxkYv1M
         Ci35bShKY7gZCJh5N0uIzJbrBKwznuu2RJN8E4le8cRdRTNPOweIHnaAfvs/QXZ7uwGU
         i9/wlmx/9YMYs6qd1q0U5U99HapTviWKKvBYT+iSc6I7s3KhoiLmOSmfldFOYbbPtx2x
         oT2BddbrPAzAQdcYJfeq/ifmxmcEFV7gS6/BStesYS64EBN3kKoNQbVTgV5hMtG5hfSf
         JePXB6WoigUFF7yF2qvB+94N5NUAUmUjKS4/m2SaTMCaMsuCSjKNxydrgVGhPEez7pt7
         gbPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516527; x=1798121327;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iQs4FLphT1rKys/F8+lYEBBSBvawE1cGDm0mRgu61fQ=;
        b=NdIOwwa7eOBfXqFQwOJUP+Zv+aRhgkghz5Yo/fs0FMsp7b1nfVNI8sEBREcQZT6GTi
         DoYLxzPYgENAlE77sA3eglp9Y/hlCSzHQHp58Xud3qpk8UScPEqWMDnZ6k5fpRn1TK/B
         CwclE8GFsbSk32zBXo2OxYpb7ss1I0p32qvGd605WCjgEeKkX+OsJp8y+8aanr6LkPAz
         lfYeFAXbZP5GbAwSvnx4CjfQgXQzL4267YT6eV9rDuKFgBCA6vfEpCv/zh4qjhcTPRXW
         7I4AwouFrzMD3ECYeSxjgT7zk1oDf/GkhxW9rB/PbyAf8luQNxeuMXu0BgN2HRjjuhX3
         qnjg==
X-Forwarded-Encrypted: i=1; AL+hErGKibMIGdt2kCu7JxRAdEZrBuCcR883unrorcKFtAuTK7xz7tms5/L8UAIQQUl58XGisT6i2UbSHCQohV2d@vger.kernel.org
X-Gm-Message-State: AB4q+uGsHtWOfShtg2xss+LXFiamIMlrZoFr6xJ2X6LgQ4XHGjNgrD9p
	+Y2+eWE4wRRjUA5mv8Odrusd5So0fbu6wRg6pbXal2CaewMk7nTXxBZmwbAO6cA+xcQbmp3+h3T
	ouY9KFkhSfFSmHWESx3nPOZ9V0ejhGFq+ApoW3jqezpjkUQ6hns4ZY/8NUGRj+iQpaB6K
X-Gm-Gg: AZFdTZfLKbB/jUZPlVT58SZeMlAr7hz5pNqZPOOPA3/Cgy1wehZDhyYqjnq3zDvNnnh
	Yk90RFkIuqEP/+eFMwwhwlcfjPrFuLhRErXiQEb1rvC9V4fIY9A8rBC5n30bcFD82Jz0sxul2gT
	vLqx7p1tI0aMHSgASTkxJIS1Tsy5N+X+Bmw5z2BfQ4txJcizWpm26ladPmVLEYhY/CCaUob7K1c
	yKoov0X2QFXfyzTRRunXM6MJ/Dz06/zGvppA+57AcCjk6sZYeNcrMpHGU5EHDYuSGdsjfkbDM2p
	WvdfBy5xhWrLDUH8IBZrvupCihr9Mu/U+AAdK+XK/1jHZEgxG9lIrURUc0HIRZ7dXlbGQfkQcFU
	bRXHmZNFPQ1949GTUYNiqj3Gd3HszbmDBiQ/DrPoF0zBSuBgTLRXCCwTYSM84UGJ58EBel6C/11
	PPJuYbbA==
X-Received: by 2002:a05:622a:a8c6:10b0:560:52f3:48a7 with SMTP id d75a77b69052e-56052f36353mr21200391cf.4.1797516526586;
        Thu, 17 Dec 2026 06:08:46 -0800 (PST)
X-Received: by 2002:a05:622a:a8c6:10b0:560:52f3:48a7 with SMTP id d75a77b69052e-56052f36353mr21199611cf.4.1797516525887;
        Thu, 17 Dec 2026 06:08:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef5eacsm176351166b.71.2026.12.17.06.08.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 06:08:44 -0800 (PST)
Message-ID: <1acaee0c-48a9-4a99-918a-c988a46c4e36@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 15:08:42 +0100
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
Subject: Re: [PATCH v4 3/4] rtc: Add Qualcomm GIO RTC driver
To: Fenglin Wu <fenglin.wu@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org
References: <20261213-gio-framework-rtc-driver-2026-10-12-v4-0-0de36b8ff895@oss.qualcomm.com>
 <20261213-gio-framework-rtc-driver-2026-10-12-v4-3-0de36b8ff895@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213-gio-framework-rtc-driver-2026-10-12-v4-3-0de36b8ff895@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: ntUlFnEAwN_el5NAm7WdXe7fEn6DY_lf
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b23ecef cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=a-3wY1TRyN_1xzP8-Y4A:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: ntUlFnEAwN_el5NAm7WdXe7fEn6DY_lf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NiBTYWx0ZWRfX4KSjTcPA1IKG
 yTwyod/MEwjaf+++/KhgeJMFOZm2liq6t4A856AjxSWz+n3m7RnP7l4ptev9aEPOMsbtmdiUgaA
 7BDMXGXgRcvWNBgpQVYemZ9KEpntyZeAE0BCsBaZALKSCTiBZvtmh/eGHvNryvsoci695UarHzu
 fMvMcqdmQiaieHIShTuprkedPIA8Qq5FtNWd6H8+16UPGpOMqt/ZXDPZAPV85qfICICnZTZTIOP
 3aCcnZLE9Nf7WQlFZzdMcADNfMWvVbws89nleT4maA9eTLQMtvkiQaMzs6tc9JBm0h6MtbuViBa
 Anxn+6WKP/NK6xlupfJZaHkXidOht7xZ6odaq1KXCYUgw1/KZTqAS1JpE4y3baaKQ2EQNw6848B
 fAimVb78P4azmbrC9zXZGstRu9dFRlcb8HDLkW2y5TeTB1qoNY79nnMFkhnZBVtXDPPpVWZq87u
 RVvL4gu9tiIOuraSHSA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NiBTYWx0ZWRfX4VC5h9CgWxBn
 nbXzRyja7vnWqnXZTAA7oiOnuJ/O3sbAbZ5UREgJWiNKswhuRPh5XcmSZ8TAjeu0MosdWiioVfx
 CnRefa5ABXLGruWyYFoIVKwIS7w9ow4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170056

On 12/14/26 5:13 AM, Fenglin Wu wrote:
> On the Glymur platform, the GIO (General I/O) interface communicates
> with the SoCCP battery-management firmware and provides a set of TAD
> (Time-Alarm-Device) registers for reading and writing RTC time. The
> platform also includes registers for configuring an alarm timer and
> initiating device boot-up into different power stages, such as:
> charging only or fully powered-on system, based on the applied power
> source (AC/DC). However, repurposing this alarm timer has very limited
> value for an RTC driver because it does not expose an interrupt when
> the timer expires.
> 
> Add an auxiliary RTC driver that corresponds to the auxiliary device
> created by the GIO driver, "pmic_gio.rtc", which manages the RTC timer
> by accessing to the TAD real-time register block through the regmap
> interface exposed by the GIO device.
> 
> Tested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com> # Zenbook A16
> Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
> ---

[...]

> +static int rtc_qcom_gio_probe(struct auxiliary_device *adev,
> +			      const struct auxiliary_device_id *id)
> +{
> +	struct device *dev = &adev->dev;
> +	struct rtc_qcom_gio *rtc;
> +
> +	rtc = devm_kzalloc(dev, sizeof(*rtc), GFP_KERNEL);
> +	if (!rtc)
> +		return -ENOMEM;
> +
> +	rtc->regmap = dev_get_regmap(dev->parent, NULL);
> +	if (!rtc->regmap)
> +		return -ENODEV;
> +
> +	dev_set_drvdata(dev, rtc);
> +
> +	rtc->rtc = devm_rtc_allocate_device(dev);
> +	if (IS_ERR(rtc->rtc))
> +		return PTR_ERR(rtc->rtc);
> +
> +	rtc->rtc->ops = &rtc_qcom_gio_ops;
> +	rtc->rtc->range_min = RTC_TIMESTAMP_BEGIN_2000;
> +	rtc->rtc->range_max = RTC_TIMESTAMP_END_2099;
> +
> +	return devm_rtc_register_device(rtc->rtc);

Sashiko demands:

clear_bit(RTC_FEATURE_UPDATE_INTERRUPT, rtc->rtc->features);

otherwise:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
