Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833815;
	b=nVLj6+ZWu6U0W29qZMAVI04TSCq1Z5wVIJhdEVg2oW5Ylyynn98hJzUjcekoK0hAgqz8
	 V6GyPPog+shboIY1LvhAZnhqU4I6GuNeLIvQ2fy9TgNj1fkUOesTo+He47Gw/3iGhTSIV
	 NDwiiid8tpZ3CoDJQ85/kpfJF4C7Jx6DAf736IfXD3VYLxAWd8VU2VLNibboNkTgarhyU
	 pGTNyNPgqi8rbmxXsHjPh+nc2LAhuAZbzYC1+LlXO/8KJPkrSAwmf9P10tsttHBmaKPLd
	 o5Xvsm/ddlidIAmw4H8XEzqlyfANMtdq5fi/6J6b+7h2wNIKfKLnPFloEPnl1DIjzhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833815;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3bQlxaJK7tbzcjei5slJ7PBtbSX5mqDGF5M5nzRss+M=;
	b=KraWIgQK6X24ScRxUfoQ/FF52JWR1iv/tnrAChT+L7JJQ6pGXqYDn85GonyGZkJSAPEL
	 Dlz4csTYArC5YB56pXekZAMkbjE6kWXkqvd9+4wiD5IrJGrxNbtMwM1fgJgWemCPhXPys
	 JZkjRHWdb/gJjMJPszjCtbGj4qMflbmHGv/cMe/22q9ElAP1hSOOghe9lcgUMmnpUmX/G
	 hoyFoYw+QP66nyT3vNfaL6iI0yDrUbNiGZNV+DOpNkHv5o0B/M6OYMY+J7KwAjhRBJGyI
	 hz21FYbFeIHBrr3412LCdbGAzUGdrWa3n3C40xI/ynVaGomUS+gv3SdTxIcE+Ik/bBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="PQb86/C5";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hBLToEZL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C60606A6B5
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 16:30:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73C60606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PQb86/C5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hBLToEZL
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FWJ6W1095203
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 16:30:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3bQlxaJK7tbzcjei5slJ7PBtbSX5mqDGF5M5nzRss+M=; b=PQb86/C5gZgFcGbL
	I/G398FD46qrO+Iqv7YlUoJIIkpRaJHU8OkRB4fNpQMqI8V/w/eRghxHx882mDHi
	1gE/ve9KpUfzA57PwkViK/MFQ7zw/Rw6au+5yiDtWmaVsKNDuL5UBBRDRQgO4I+O
	On6V/zFGh5InX3Obbr9RXhcJWvPRmUGdwf2LUp7ub1F1bi6YMP+RJjoYYf8jEWaG
	imOgOTCSNEZi1wJav2IusDfOnngcT2rS/PuDC1GPyXcWlhrWWOwhKMDBb0JuHMTF
	6hPC2w3RQn1X5tItZpAa5BsPrHAeCzYRm3cFyxn2Ahwr2Gc2IawtTSh8uBcJvKBs
	kenNPw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8mr8gx1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 16:30:07 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db0636d859so57913137.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 08:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796833806; x=1797438606; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3bQlxaJK7tbzcjei5slJ7PBtbSX5mqDGF5M5nzRss+M=;
        b=hBLToEZLsKvpJY2RCBcuTa2bGCyPT2S1GgReFIbwS5SGAV2vY31EoECvSJdwISsSXh
         Wq0+SkQBfvJHSJLVlbDFA4fA4aYabcr5LJkNQz0weD/9pX7po4N7VRb/BEJU1wFJJHsP
         QRJPSf6GqU+twLELw7xVXWXeFML+JuZiYk11us8zLsb9YKIGrBhVg9GcwOg7TrejKBg1
         y9j4MAXAfnhhoMpXB7PEyAZbNw8i+SXrTUA6pmbqdkZ6/WKMiA3MdmelQI/i5Z6xjK+I
         a2uT4mkxa+g8IjA5oWJuRe2UjmThg0QmCXRVUOQYZTcNg1262+lCbQX/IwOb5rMLsGgF
         uIKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833806; x=1797438606;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3bQlxaJK7tbzcjei5slJ7PBtbSX5mqDGF5M5nzRss+M=;
        b=YWlt7siWhR67keqy/WEp87PdinBO/LOSyYX6Wnp35BIqpLJIgneU36TW6mZKx/GXkk
         7ElLXM+AO+0GdeRIqjWcW9MyzoftgpF57H3HNprwGW+k5vYNQw0YDEi3W6aNAiH4Ga3c
         ofYaAbkJjFRlhfrzFSgS/PwJGwoQMUp/y0kJc4KXktIvZKGYQxsrNNtdV74aClxwJAEe
         rlW6cfmfAnjdNKuH7ysE7KwrNPULj7Vhq6KWWiVsTo34nMl9neq2ifyz1hF+a8BUyUCs
         Z7ZEHHnbj6zn3XnklOS4BYGAujdRRjI/lv4K0g0ZLSuoUlVAwrNehvygQnNNzvsF//7b
         EjtQ==
X-Forwarded-Encrypted: i=1; AL+hErHseMg+05zznqb0uMd3svcbEI1juYL5LTLkLikCm/OJO4q10awtfDPG9h36r5yF02ltcWyJU/Q6ETqYpo3X@vger.kernel.org
X-Gm-Message-State: AB4q+uEcGwOB1nTKaDTEjOEGqEhUnBwqR1ks0VJ/2dAC/dlxyEof38Cj
	/NtoGCslSNgiK2qxfXN5u3g+Sqz/4K27KNp5eWc5236PfbfurzSEOjFZKcCTgWJ/uehD8QVcY89
	k2DgtwCfIGmdbl9LKObGlL/QZAwOLIgNs7H9iKbeMA94Bpz3KPlB6PyAI5Gao8Q17JcrT
X-Gm-Gg: AZFdTZeSKjpE6Nbzu8r3fMGFMAkD62Ww0tkU63rPQbElcedg15+JUcW3nQ6db90vYEI
	Lp7t8vJ/ydoe0TfbX3LxJt86nCMc+aPHG5VLIyt4PIl0KYOuWW/c76SI5sJNJrcrhdzXrW31W1/
	Mz1TqfbKcx1qomfOm/DBGcn0D423vxbKxqdzFYme3K/5xuh//TYWX4a/CeOJEgbCh+W62gFE+zn
	AlOddPaQIT7leRcsj9JEkzMVlzb4EUIPyMQLuimARhqJ/SwfBo/SYt+nl43gyOVpN8hXGv7KCMr
	b8nUyAw6zB5AjGvIv0akweH2GqHi+k0RpuLzsg9nw/SxXHAlP7wK82N4IBfk/pLsmoii8Mz7Xu3
	GVqOxZs0vy2ml9OfPoa5yqS/9bq/jut4eRHet+6kvGDnuVfEVoe9g8kcVKHfzEJtD7B4C+Q==
X-Received: by 2002:a05:6122:290e:b0:5f0:4bdf:8088 with SMTP id 71dfb90a1353d-5f0566112bbmr1188298e0c.2.1796833806363;
        Wed, 09 Dec 2026 08:30:06 -0800 (PST)
X-Received: by 2002:a05:6122:290e:b0:5f0:4bdf:8088 with SMTP id 71dfb90a1353d-5f0566112bbmr1188251e0c.2.1796833805903;
        Wed, 09 Dec 2026 08:30:05 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7e82sm93382866b.38.2026.12.09.08.30.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:30:05 -0800 (PST)
Message-ID: <ae7229d7-4ba3-4bf9-a0cd-cede853ececa@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:30:02 +0100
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
Subject: Re: [PATCH v2 2/2] power: supply: qcom_smbx: Add PM4125 SMBLite
 charger support
To: Raj Aryan <raj.aryan@oss.qualcomm.com>,
        Sebastian Reichel
 <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Lee Jones <lee@kernel.org>, Stephen Boyd <sboyd@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        mfd@lists.linux.dev, Rakesh Kota <rakesh.kota@oss.qualcomm.com>
References: <20261126-smblite-charger-for-pm4125-v2-0-20656509518b@oss.qualcomm.com>
 <20261126-smblite-charger-for-pm4125-v2-2-20656509518b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-smblite-charger-for-pm4125-v2-2-20656509518b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 1PsWUoNPf04vWvF_-5KDpDUBiBzUkiQ5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX8aslCFH8248z
 G6DuuoM5e8mKyIqrT7JXfyreUVZg3d4Liqpdq8kpcIxvJmvQLntlNR67o29T9Q7RrCH7uU8VNy6
 DMENEKuQsSnPaIgYA2SgFRVsnR9gFOk=
X-Authority-Analysis: v=2.4 cv=Z6V5j3RA c=1 sm=1 tr=0 ts=6b19820f cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=8NlciCWQKlyw1jTXcS8A:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: 1PsWUoNPf04vWvF_-5KDpDUBiBzUkiQ5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX8Ni+hQK+07UY
 8MtqYmaJJVR0/aDCREtS4ZSpPG7DcCiWdr6FHAt+Z3Cqn6qAjsTmWzuJCH8Ez2aLmzGkWKYcKEK
 sw9QNmNgm+tETRdl9Azj2RN3UVloGxb/USv/ULq6OoJfUqKjs6oMti+MeI/3im7YmmHyxlbeHx7
 6yu427Es2X3Nm0KEBiXegf7VtoxdxlX/lXJaPibhlC2T1lhmhUCyajlMvkIM7Nv0nnr9pRjWXnA
 2JIgyQb3rLHNMVtr3bZcQDmTE2f+Hx1NkoWxBUt7hpKS/qllpJG+UUhkOO2xSs6dy/o1O8RL/ck
 VN19l99ue/XWNX8UmdigYOMm0v2wTN2Dv01/DZbskWqiLIzlRj2LccCM3zg6g/UMwpkO/cGsele
 HQDhP7pxzIviMc12V1Bm8xhEmFCqpxMuEurWogTg5T4xlj+vfqfpgYwdOc6E0pc6cybQk7ZrucG
 lSOrU2BzuCv4YGCI/eA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 impostorscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090061

On 11/26/26 12:00 PM, Raj Aryan wrote:
> PM4125 uses the SMBLite charger IP, a reduced-feature variant of SMB2.
> While both use the same SPMI bus and driver model, they differ in register
> layout, status reporting, recharge mode and JEITA configuration. Extend
> qcom_smbx to handle these differences so PM4125 can use the existing
> charger driver. Select register bases and handling based on chip->type,
> allowing SMB2 and SMBLite to share one driver and power-supply class
> device.
> 
> Signed-off-by: Raj Aryan <raj.aryan@oss.qualcomm.com>
> Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>

This tag chain is invalid - are you missing a co-developed-by
(signifying pair programming)?

Your (sender's) s-o-b should additionally be last in the chain

[...]


> +/* PMIC IP types */
> +enum smb_type {
> +	SMB2,		/* PMI8998, PM660 - SMB2 IP */
> +	SMBLITE,	/* PM4125 - SMBLite IP */

Avoid tabs other than for indentation, please

[...]

> +/* ================================================================
> + * SMBLite specific registers and base addresses
> + * Source: downstream smblite-reg.h (qpnp-smblite driver)
> + * ================================================================
> + */

Please follow the kernel coding style.

> +/* SMBLite peripheral base addresses (PM4125) */



> +#define SMBLITE_CHGR_BASE			0x1000
> +#define SMBLITE_DCDC_BASE			0x1100
> +#define SMBLITE_BATIF_BASE			0x1200
> +#define SMBLITE_USBIN_BASE			0x1300
> +/* 0x1500 (typec) belongs to the qcom,pm4125-typec peripheral, not this driver */
> +#define SMBLITE_MISC_BASE			0x1600

Do not hardcode silicon-specific bases into the driver

[...]

> +/*
> + * chg_base + 0x60 = CHGR_TERM_CFG_REG (termination current config).
> + * SMBLite has NO pre-charge current register at this offset.
> + * Do NOT write pre-charge current to 0x60.

The last line is at best unnecessary

[...]
> +	/*
> +	 * SMBLite vendor bring-up register writes.
> +	 * These are undocumented initialisation values derived from the
> +	 * downstream qpnp-smblite driver.  They are SMBLITE-only.
> +	 *
> +	 * Float voltage is NOT written here: smb_probe() programs it from
> +	 * the battery-info (or leaves the hardware default untouched if no
> +	 * battery info is available), so an unconditional write here would
> +	 * clobber that "preserve hardware setting" fallback.
> +	 *
> +	 * Charging is NOT enabled here either: smb_probe() enables it only
> +	 * after the float voltage step above has run, matching the
> +	 * downstream qpnp-smblite ordering (fv_votable before clearing
> +	 * chg_disable_votable).
> +	 *
> +	 * IBAT_STATUS/VFLT_STATUS (chg_base + 0x0A/0x0B) are read-only
> +	 * hardware status registers downstream -- there is nothing to
> +	 * configure there, so they are not written.
> +	 */

Use AI responsibly, no one is going to review this mess

[...]
> +	if (strcmp(pmic_name, "pm4125") == 0) {

Huge "no", use match data

Please analyze whether keeping smblite in a separate driver would
be better, there's a huge amount of diffs here

Konrad
