Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305486;
	b=vigia9iO/GG24kmhWsDYJClGowTPChpUHi6MNkOZOoynlvHJLaVsb7vKVNi4lupGOXg7
	 N2jxtY47RM0q+kG8TQwoBJ/mAFlla7f/PtqxVIZ8zlNWQTiWjVMjurx8JkLl8pOd1muCD
	 /ROGK9t3tF5/Mb/ZfSyBVnUetMprfH2zBRsmv4BnTT5wxScnz/Y4llpUz0LHJivEHK5FQ
	 QexX+SQKPD9F1Rupd2uk9rBCntt7blT9dMkrvU1SKuT/XpQMTi0dWAP/+29ixbnF6IizO
	 By02crouu6iGbUYdeNXk588YE7xUl5qsAjUodQchYL604BsNEG69QhW2adX7BcqdVWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305486;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hSAp/31TYmxrX+AROaXiQFdfmQWyd+mB9f0NzOThH+U=;
	b=zWjIgSs7HZbQK3cMFGaSSbHVsvvESseooK5jhq3XFicnoaU8/egmeEdSPLMzNMQzOg5z
	 MlIL5LzhRuY1cE2K8bGh30llSTR8MFXG3V+F5uaxhpqOdR4iUJqm9EbPP94/yi4J/RxHm
	 O6a7cG+ff2TqZ4zu4fTSTMQ7MU1FAAGX139cg8CX86bsY9HRBIKXgeEor7/XHSLr/Btav
	 ifpTjso73w+4RJ7EFxtNsLj4LOh8Y56IMp6YQb/YiTA9WJ2My1XHL/vOIgCF6rGpvuOu8
	 nz6neXGRF97VVZVRCAiQh3JYb+TuAYlSG1OBQtjjNc7ji/AMZREM1uNVLmqYhzBEl0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="a/5ysrIf";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gg1QQssh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43ABD606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 13:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43ABD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a/5ysrIf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gg1QQssh
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGQrA757044
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 13:44:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hSAp/31TYmxrX+AROaXiQFdfmQWyd+mB9f0NzOThH+U=; b=a/5ysrIfu3Xb2y79
	rCmf1H3neVTZ5HqBUpFaO88Of7cKWfAxW3Jop/S+iO2xdVRBfOiWaAGfUby/ET2L
	DHUpHlfMP/mV5+ESeYN+uBY0llcCqSh629ORzi2bnrdpGxOA9F2JVH0asSIz3r6Z
	/oiQK+j58CWG9XdeZds+N8DHd0reEUkHeo8BbS03zba/Z/bj0K0nNXlMr3An6ITQ
	eR5ovUM4oiDdogszT8SOreTetoQzffjCPd9GqbD7n12O+pnLAcBUeB4seV2bjGTf
	HyWlz9TwKuTgvJ8Frs1bZoCkmV4RE9EECk1STJ8dIMRIQFdWpY9cvy5mX6m7igxA
	oBzXJg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqhwrr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 13:44:44 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53630cded29so40737541cf.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 05:44:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796305483; x=1796910283; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hSAp/31TYmxrX+AROaXiQFdfmQWyd+mB9f0NzOThH+U=;
        b=gg1QQsshFKmc1sq/f2VuVMT32j5IwasALLPJNw2uCvdCow/LCgzVzu05/Ivx7yS5Zw
         6cK0cKWG9tUAH34uVsh8d8UoU5veS7BOOBjP9Smx9HiZQv61dC3YXghH6CTZ2Mud3SQI
         ePgbjy1sbQuuyRKI9tV3AJ45koLOUKUJda0b1LZN9VwNU0PuNZIYKXLqtnXxnRygg/9h
         bm6AVv76yzFqKsc3JXWe4fdtp2fkR/4uxskAmy5xY5g41/dp4W6TDpq8X5yF5cceipVO
         osyO4EcIp/zRJOd3EbeQlHSTFCWclzel3sDsDK5bR+wpy7sMRk89VXU52n9PQc6tI6O8
         Z25g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305483; x=1796910283;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hSAp/31TYmxrX+AROaXiQFdfmQWyd+mB9f0NzOThH+U=;
        b=J7BbU97qIv7Y33ZSeKN0YAiDOUlHLusnlyt9IC8MZb0Uq6Z1ShufSVrGF/e1CKgC9R
         OB1FaZvhDgarCPD7W6/hRuxgGq+E8idwXyCq6FVr3LscuZ1K2ahxSJozUeSc6P1c8Ghu
         Zjq2v79quS41NDjU7kc7yZixhn3FiZx7nwETvLVKDyFMIZZDQd20XUDQHKB5kJPuNLRf
         v4heIvJ5OrG0tlMX8twTJMiAh/lP1xJ+ggfqidcK/WSxRmhM9Y1G9l1HkcjNoisvv84r
         wYMno2yMFyxuLAyjl1hgsfMXp0FL7Os6MMElnV6VDGrfetBRCfN14axtkJ6vU4QbOpUq
         Xd3w==
X-Forwarded-Encrypted: i=1; AL+hErHKeT6JmDii26jXx3Wg4lYJL6UGuwaLFnFZHvVtZNsIAOa6u13A5yE206efj2T+FP9PeQ0kefFuYTcLM1hF@vger.kernel.org
X-Gm-Message-State: APuU4Z9gnrQNC+dBs/hVth8+ho3JZMomMlYhdxvWpdx4wR834LQ0dR6B
	iQwpSqpqko0QDiYvScbUBKTAximhuvDJjv6Hg7X65GmGC/DLYBfRwJDz2LBm5pY+d/9enegn76Q
	B/b+2ZLqy7dr3zyA9P1zi052Q6gZrY1LWobPPDSHGQOYnSOck4+v4HZ5eyVT4FqiswHgne+rma+
	/b
X-Gm-Gg: AZFdTZdXl6TUc+ilR/1RUVfetcj1FZi3JsajQpvE6m+ye5LDBnoT3knbHn3tc+dTWzo
	XmK1MnvGRhSAigMc4foDhueG+4/jVv2DRmZRLBFU2h3BHLrBHfgUnUd/0K0QNN9EoIuremTj1iV
	EeKEp6GX+kbn7yR5iH4x3ONs5Sz6IC2KaF+Ge0yzvIj+kDZBCZ3KSgBeFMUypLsTZSUcxA+TOTk
	Y/O8gsQzR0sMV7245VNLwX718ge7VNvuoXFeluAwAj8bwLFWd04hqdb6CJ/B3IDbS47MhP8Sqab
	8ybq9CT4Su2HitgR51ojWjs+7aWh9k+HEU9jHOUo1GTcG6+jV+CoECAGRlKb0hRWpKb/gE5AGdC
	GFiG40hFh5C9o9nmfwxGtLxp4spi5jBWl5069etddyN2YvBDTW1SyIn8LqjDKZR4Ka4xuoQ==
X-Received: by 2002:a05:620a:2315:20b0:945:c5b3:6356 with SMTP id af79cd13be357-94a745a82a0mr265451085a.2.1796305483421;
        Thu, 03 Dec 2026 05:44:43 -0800 (PST)
X-Received: by 2002:a05:620a:2315:20b0:945:c5b3:6356 with SMTP id af79cd13be357-94a745a82a0mr265446685a.2.1796305482940;
        Thu, 03 Dec 2026 05:44:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370e8ad0sm17323388a12.18.2026.12.03.05.44.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:44:42 -0800 (PST)
Message-ID: <71c1a404-f66c-45d3-9755-0c6b7faf44a5@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:44:39 +0100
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
Subject: Re: [PATCH 3/6] arm64: dts: qcom: pmi632: Add LCDB regulator node
To: Val Packett <val@packett.cool>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
        Michael McAllister <me@michaelmcallister.org>,
        Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli"
 <gpiccoli@igalia.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, ~postmarketos/upstreaming@lists.sr.ht,
        linux-kernel@vger.kernel.org
References: <20261109221453.658316-1-val@packett.cool>
 <20261109221453.658316-4-val@packett.cool>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261109221453.658316-4-val@packett.cool>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX0Y0gmHDOJPQa
 bmHpjKN6XWK3A3+o45Fji96CM0+KZEyRpNiYAqjpeaT+8IuXgk8L29LDS2YnqiM0od6cJiu2ABv
 nEz3Y0wE4on8c/4DlxT8ffXoZWyW8jhQYXr3T56R+C/RooYSUdwsSn+3JeQlU+7TK+lGHJdlYkZ
 gR+qCE/YL2BtReP7xU3DMzKA27ru2iyIDo2BkxlyTKJiJ8PpDYyq+Xe04S7ce+I7LAYecAcApmo
 cdM1WvYl0/itc4dpwjsVKZBSsVMSsHRKczizbdDvqoyPmeM8y0ijamMHNGLLuYvzVYrwDQF5XEP
 MwtopGgM+/tEbWFZvtXYCkLdM944Fwg9KLijvMZIViWtsc94LkZgt3WpKyJTlnFXI9ZUSiVRZNh
 KxXiDUthCUE9tnFQ88TP5FrSGPqvXpyYFwSrbs1lIzZHiFha25SGjtYt8LCb9kVs8dO7/Lt4Yjz
 qwobEsPjBwc4lYjpDEg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX3bDmOyoAB7Gg
 mvTwc8py0m63k4hfuBdru+Gt+pMI5OzNmIH/vtAga73N3aR1hAstK86Lgxr7IhjaoYxS9O0qss8
 uwotv7ARi6D8uZCGHKHe8w91t30XJjQ=
X-Proofpoint-GUID: fLpUrteXiJ70aUjfTLOV7V0PTsR03nDQ
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b11724c cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=p79D37Q4YYVdUAewaoMA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: fLpUrteXiJ70aUjfTLOV7V0PTsR03nDQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030054

On 11/9/26 11:14 PM, Val Packett wrote:
> Describe the LCD bias regulators provided by the PMI632. The ldo/ncp
> nodes are left blank to let the device trees fill in the voltages.
> 
> Signed-off-by: Val Packett <val@packett.cool>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
