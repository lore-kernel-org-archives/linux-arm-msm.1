Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914272;
	b=CjiQeG9JEqpvX52Y4ZprJYbynYBXSQApjgbYbNzzd0+gRWJFHdgFWB+Lh9eHn2kNZ7Fw
	 UyVM1RmfDFlfi3Q02Dlg3xUWe7PhxWc+G2yoeYTt8+BK/TraSvWC9Z0WSeDk7xr7yR8y0
	 iZGCBliJ47KJU85HHz4++0evM//CZTnC3/TQwTeMTXoQJFgdl3jkFRVKBiqFiK3Dz/+Bu
	 pC0Y7fplhyRmxlfq+biYkHH0EX/PztvszxzNJhEIFBy6G6/Rv2gy5FzqghAoveGriQ2uW
	 Rru2s+1j3tB91OFvd05cJHhGPNTKzYz1Mnb9+Bfprh0orr64I8j59K/Uc72+YGiheUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914272;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KY2aZBd5kQy7UjiSj9bX1L6vWNhAn6kAYNAL8QZcqpI=;
	b=lDCP6t9QJZ/UnGvfjiq1DTvOwc49xq7iI6Fd6nhLwxXMH/0VZ42mZUqfYpwKu7EQg/Nh
	 fD77crChq1Ru6ShawlA8JvFpGqVc2lb9eHf2m061aXBXvukN4DLxfOR3xNtevmnB2t8lH
	 GHrWPcdZCZ2FwTxTnpyIxNc+EMbcBUemsoGHODDkYnRSUeY/BPfXbWk8IREb/1AFXm1yL
	 iNuGUrbALXLBHAaq0xJRPgo6iTCo7c6YKxpOCwW5Sm44OV070U9I2UgyshRmG1Uc9Vlw6
	 nFC6txPhBSFsLkLqkHd3x0y/kr4wZpyT4sLETbZ3/d9GRozL1KZcVix1SnLaJj1pe8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="RwDc/9pr";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NN6D4APs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F539606A33B
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:51:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F539606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RwDc/9pr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NN6D4APs
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAASXqp2396931
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:51:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KY2aZBd5kQy7UjiSj9bX1L6vWNhAn6kAYNAL8QZcqpI=; b=RwDc/9pr13daLhUX
	ORy8qvAXVCv4zFGJqer0dBX7yxKTumle31osr64W+40ufCUHDlHd62v5NEf6rWsk
	Wlv00U8AULFVVWraceGfCM6HeXrs/RUEiSfWnqjLMUze84kGqWBbfMgcRcOg3s39
	4HT6yaAFkBQ61uflIkQvtI2sEGgvYr/ZYO6j0TGG8zcxopt1WoAchjYusDI0mHRD
	9SyhphlVeboZRU9A3dapsr2iJu8HSwXr04Vca8Q1DbZTnUQE2xoBezbQqXxxDRTq
	z0FWGHbQp1XIiUrJE9Sod1huPilIfYxieGItrLNUf2G6AhYgv3AMtYsTxWU0YZbH
	mZSIQA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2na7dk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:51:10 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-990758837bdso40907241.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:51:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796914269; x=1797519069; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KY2aZBd5kQy7UjiSj9bX1L6vWNhAn6kAYNAL8QZcqpI=;
        b=NN6D4APsaHL1B6JBmsVoxQ3u9TjhetN8oqlLLA+TQEm6LkChqnFJ+jdh68MqunQqpK
         zvIxAXn4LkZ5EQtCCxVxeAw6s5uJm6pdX8elNlV9cYrP2zMRWJMhpMfBZppn505xy4rI
         OOLixcLaPBxwFk+n2F22o38g0dorJL5XLeTDxRp9wSuhySCrPf6q7qY2Mqhbq5uU5oVf
         hpudF7v00EpJAIvdS1fYBZaysKfl1CPI6SxoYtg/K98LhonqxahxzOcWnFNQBH31/sso
         6msdCakjaup8JAw1hvy3O5kqg82FfoSR7jV51RB8rfFASmv6iSJkLMkTNauriQLCu1D6
         jc0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914269; x=1797519069;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KY2aZBd5kQy7UjiSj9bX1L6vWNhAn6kAYNAL8QZcqpI=;
        b=kjb9mcX7qAzPaQ/jnRH/6Hzjq+twapB/6v4pSD5UrKxrlTCV9X9lZdOQYqZFEAJDO6
         xmo3uwsFCCzdFPCwB+F8SuRI49aLB5fQLcrYlyTyNAFFKtS43nUMWx2aFg+jF6nmVXrh
         Ir+ub9bGdUXX8kbfLxpebISiKHVkANAPTTaJP/kCYE7ikKPzv0rJAl0kZx1aqUCgiDUA
         17LG84CGn7S8HLtajzs9SM9KYI79WZqd3786yeTZk6h5LDOoYwLA8Pkq3kCToDQYNqaV
         wOR5eGMQRIEoiLEd77VHzroRp5lurcwkDiP6M73ZLftgvd4tJiAlCtcY5GDT0mPf89To
         jmBA==
X-Gm-Message-State: AB4q+uHsaOAUeUSAK79+xb+izG/oeJ0292hG3+HT5MkzhaTbfB9ilsC6
	QpwY3gxfg/yhg8tUDRZtZS+9K2rbKL3TAbRRNOBUkDXvaoREPc0/bVWvJ7SEJqh8bzeQPnCb6C4
	Txr0IzXHxftHb+NpvBgNV9PFiJVY09lmligdSFmONGOUvntiVjR70I/O97lKDO6D8pCWd
X-Gm-Gg: AZFdTZdK01WfxGVF0HMMI7LwgmOXWMnNDIQ6ycl2wwvwnC9PwzyW9Y44zDvwcu9qu1A
	OQ2CPTIkeS0tvCYIJzMvI6+8EiLl5epEfPYQwTdy6ChcASGplc8OxAvTn7hTcfqd2ZogFtlGypu
	LAURRVzW8Kig1u+oHufxJ0/wGiqog5B2BMlccNFx1eqtSzMuHxvgBG5m1cpplkFSaxScKR/HmyM
	SmhPjJdO2EN4lPnPHZWgrLq84RmgcPQS7UZJmOZKd/l7cKetHzmfRvbhxpQI0ltU1LWBdytVRFO
	aHW2/nYEgW0FFqRDJb4yKO1WxqQWBb3WkRzwJtxUWuf+hgF2XNqiSOgWroLVLKWOB1OCFI7SjqL
	wmUuhOpWJZ6Yn+iGJWwmwY2m5efnW5PZSeZC7liROYB4z4PanKLC5RoJ5ZIiglgw+EeYNa7E=
X-Received: by 2002:a05:6102:6818:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7db4fd0d665mr3378811137.0.1796914269506;
        Thu, 10 Dec 2026 06:51:09 -0800 (PST)
X-Received: by 2002:a05:6102:6818:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7db4fd0d665mr3378793137.0.1796914269098;
        Thu, 10 Dec 2026 06:51:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6662ee13sm1726829a12.10.2026.12.10.06.51.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 06:51:07 -0800 (PST)
Message-ID: <0b6625c4-87dc-4311-9b6a-cd8579e3d740@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:51:05 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Add
 touchscreen support
To: Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261210-mahua-t14s-gen7-touchscreen-v2-1-74714a7813af@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-mahua-t14s-gen7-touchscreen-v2-1-74714a7813af@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfXz2SoBJnYQmOD
 joYgMzP2VfV59Y7RrxrlUWJaX5ftlGPJQ3RHVUfZyemsD16RuWe4g0eDFzye9uwGyelamTz9B4t
 HxDrLo9KaLoTRItcYyhTxrVkfhoQRHbbY8yl2/klUJcykeDeOTlIjfBNx4z6lo2CiOsN7Dp7VX6
 qBb/obf2tFN4eDYk9JkmVzn/aAv3UstoJo8EGpeihqks7wvIy14ZbZL4P9KLM9hNCajYpDQjtrk
 kOQGVVfFAqexgP0dcDdCoJPqRX/6K+GelOPdKfTMh6/Fx9TFQg66yF8sbkuD4L1M/hA1HdypyaJ
 HPg+lCExfQoK4KCwKqfNKxJW8bwL2l73/k+c3EkJ4eMSyLnMY7EU2Ngva4ksLDsKemp/l/1Ss4l
 GkChbwdGT2Iju1sFNdXWwop+XpNVQz34Xq8NWI2K2C6ELeWygwx2Xacq7J7dL+sVkmG3/2O+F8t
 8f9D7PTb4mAu/f6BsrA==
X-Proofpoint-ORIG-GUID: 4g64obU3_Biney-_yfpY2Zu28787z6uC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfX8hIZmhHtUKj+
 dnWhU5HrLxbMULPLIle8191hQS3n1InUJVW1qk1W3cmz5N05hnlTXXoSlca/jSFhGv/hMGIjN6I
 N6d2nw6bKZp19iMnm/s1zaiVaLks63Q=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1abc5e cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=Wk1CQfNGwlM1LFcHN2kA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-GUID: 4g64obU3_Biney-_yfpY2Zu28787z6uC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100059

On 12/10/26 3:29 PM, Abel Vesa wrote:
> The touch SKU of the ThinkPad T14s Gen 7 has a Parade TC3408 I2C-HID
> touchscreen at address 0x24 on QUP i2c8. Its interrupt is GPIO 51
> (level, active low) and GPIO 48 is the active-low reset line. It is
> supplied by the misc 3.3V rail and by the 1.8V L15B rail.
> 
> Describe it so the touchscreen works.
> 
> Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
