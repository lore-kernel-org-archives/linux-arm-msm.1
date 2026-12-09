Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808980;
	b=Zs0vMF3S0FyfoKDCx6bwNfMBqB8iLkvw2mUksyZgBbPZi1+g6sxlx97D8SunBptKCxuY
	 +yJ4Qrmy6ArluAdpLtqqO1QV/uu7/DAdGgNiEfsg30xM0N5Qf84uJ0+bUsn88+JuhfElz
	 RXeHoIXPEevKKstxg3jsoA4OdbT+AupiaVvztl/YFVE15AC/MICgC9NVvxI7GD8K/vA6s
	 Sd+GvqGCPJ826ZQjJshNEl+XTjGNhke86NdxZ0coaccGaLF/Uxyj/nI/r/ec+s3kHa4/F
	 YsCW0zKjmYJZeUAmYbuc3s6WiZ102mWpIjKWk8IckeZhMAgIVZcBIKnKU+07MQ2wbyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808980;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WtrZ5r66jedHH4wONZYhUPidz2FmCOFHdGsvRzUMnMQ=;
	b=jGzVAc0LL5AV/75ZYRkHIHTo8g3u8l0ESVXYQ5V6yVhvnDxQxay5kHjA4Vvye5YgCgIs
	 kYnsHNtxGPr3ObWwhl51/Rcwa5DxyQ9P5MSrOXppn/l+eN66yz1aZULuC2ziqrqLIOMZF
	 IXJEUjBOxHSUH9zIrdza/PCwVBwBRXKjneuI6jH0R70FI9L93PIpkm1h5Z8g3sRET3gyh
	 uElK8LFAiObOAWCzAKUo8hbwXqpy+GVICMUKrlLR80wu2r/O6gmdpiC1LgdyKJeZdlfPb
	 SGI1U7CW+MLIBh1eifKt2JpHJJi7ODS84kzOc2oCn41X8kfojAlt3Nmx8lUGaJm6mAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GEuOpjLb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f563M3z9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 646FD606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 09:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 646FD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GEuOpjLb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f563M3z9
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aSu81111165
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 09:36:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WtrZ5r66jedHH4wONZYhUPidz2FmCOFHdGsvRzUMnMQ=; b=GEuOpjLblrVlkLDY
	/grTKGYHz57DQv8YcVy+RHOf8IYzKW9Kny7lHdYo7iRg3WlehAlClaTx7fx89mF+
	9rMM8kQQEcbQxJFshqVPe3pdTS/bGDlfcTeBrznVD8sVmPurrWtZN8F+L6ugLOFn
	K1z/FMWwayiXkvm3r6AwLKSm4nsDWYT8IcHgkaX2X8Jvqp7fzCWuOrxT1IKkUUQX
	MbMwowy3ade3L2+ovK+5kRPFwMYY31wTEjnpcOydjcvXwlCxTJeUzQ1MXZYqj6aZ
	SR1zOUmhL6dSonmQGOJswUtSQGhQ9w+X7Ak58yTmcbvlpKuJ4WTp0aAu4FgbROwf
	KP4RZQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1aw77-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 09:36:19 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so680778a91.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 01:36:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808978; x=1797413778; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WtrZ5r66jedHH4wONZYhUPidz2FmCOFHdGsvRzUMnMQ=;
        b=f563M3z97ZjaT+4Fm92Cqz1b656IvNq118FmRVn/TPz6CwWPaS8h7mdiH1a8F/bd8C
         RK3h4U0jhCnHMqBwqaXYnWO10wfw2McxKC6RMuqYEwGRDpTSbNHDXtAx6ZC5ju2/Hec+
         1r4mB7eyi5+O/lnIG2/pk3rHMYNEo/pmnyrEk9z0QRnOyGKDrltyc6nqBHJItAHpE16L
         no3NdgNN57zRd7mzARtHWPzSphDONE4ABq3bLhggOTVDv5/VssaM8YoVAyolWwX5bFWj
         B8aEu10ScL1GDcfNUkDYyht8j9MpqjWEJnLJJvz4hzvDwQ7pW2VhZQWDrtyuTj/8MQlX
         CfFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808978; x=1797413778;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WtrZ5r66jedHH4wONZYhUPidz2FmCOFHdGsvRzUMnMQ=;
        b=bUMqs2uOtdCbSgZ+GDRG7yRSg4KnUTT5u3bUajFxXhS2pbsCC+QZ9rPns8Mw3onmb9
         DR4RN2P1PVlCu2Z5nfkDbXelHPVZ77h9kKpg1wlxo282eZeHyAQdYAdnnOIiEt0Zi9Sn
         B6f7eKCmMZ+Cyf1+uDU94Z1LcT5VyjUa3DfJrlPw5a8gWMHYPpgd1KNNcs70K7LrGQeJ
         HyHGpFn6M8G1WJb9xvb5o3Wc8ExGoPV0+cEhsoS/cO5yRSiDw5pLsHHg9+5wpIPdudRo
         d0+uxkXSrbiP4fg0t9E7Gfa5AqQGZ/UbO8ckBRweh4AGOrblGz5UgWKP13+zENthpbbM
         6LTA==
X-Forwarded-Encrypted: i=1; AL+hErEBtT2XcLA3NVFOXzoHXvPki+K5uVcVncV394WRxQeQYAMPiZcI0wncF62Bfr7Smp/re3NCOwo4lELIq5IT@vger.kernel.org
X-Gm-Message-State: AB4q+uHhrB2ez8TRnb0Aj+s1yAcbHeuMGQ0gZjwgEEnS0viuivkaNHYe
	tDdSvNzie98JeBXedAawGwvV5JtGp5lSRxwhaWwTp3TIPdc0V3OjusPfEy8YLxhIBMObkL5wJ0r
	65nV6hFyMlplQOKpSug+bKw5pc7iHfRlMFE3aMGD8oAaran/5kNXthSx0RGn4j3HWESQroRTdna
	66
X-Gm-Gg: AZFdTZeYas4cPMZormcwBPcjodgVRVIxNTmdj8vF0EPKyzxrjY5XWji7CIkiLzFrqlk
	BgPwD5Pv1AWSuK7XJ+gp+nDMqwzxs4ICa3Ma6g7nNiBeykPjEiGPMssMIAIJ/VrZ9e4r2AxRgYj
	wP52lnegy1C90/YnFhwy2gj4oBNtiGMsOLXgGup6+/fi3hZft+Kx/5gVaiVmuorFqfvJK+oVjed
	RDgVKtfMnsaOs9NV7DNn9wmQGIY2qR6NVA8gRxPBqLYY7tLTpBLQru1fzml+tYrwJozlIR+J2Sa
	McW92td72JXLpwvDSjGMeu799Ndt7VvLvHke5zT4LOCiyNrRiUWUbnYmHiOSyAfpVEndUYQngeN
	qsNSXt2umwhukNptAShiEowJRAT22/17Iexv/Z0wyqp+vC01B4T8jA9YznuOAyXkK4rFf4sZGpT
	77YfMN
X-Received: by 2002:a17:90b:3bc3:b0:3b5:b5f3:52fa with SMTP id 98e67ed59e1d1-3b86f30a653mr2514870a91.10.1796808978368;
        Wed, 09 Dec 2026 01:36:18 -0800 (PST)
X-Received: by 2002:a17:90b:3bc3:b0:3b5:b5f3:52fa with SMTP id 98e67ed59e1d1-3b86f30a653mr2514860a91.10.1796808977830;
        Wed, 09 Dec 2026 01:36:17 -0800 (PST)
Received: from [10.217.218.20] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8844cc0d1sm1411751a91.4.2026.12.09.01.36.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:36:17 -0800 (PST)
Message-ID: <dffada32-4630-488d-927b-e711f011c5ab@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:06:13 +0530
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
Subject: Re: [PATCH] i2c: qcom-geni: Allow minor deviation in clock rate for
 clock map selection
To: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Cc: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>, linux-i2c@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261126-i2c-rate-v1-1-6b8c5731077d@oss.qualcomm.com>
 <eeb651bf-a627-4442-b9de-da73f70c0e97@oss.qualcomm.com>
 <awkORIPhj/xiG2NA@hu-varada-blr.qualcomm.com>
Content-Language: en-US
From: Mukesh Savaliya <mukesh.savaliya@oss.qualcomm.com>
In-Reply-To: <awkORIPhj/xiG2NA@hu-varada-blr.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 5sGtQWT7nb5IFB9QYCDp3mFv0NSshtfV
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b192113 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=NHw9Vugk5womXUklIAEA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=zZCYzV9kfG8A:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfXwKEs4s1Xaa0V
 7mr4u3sxlJrTAMZF6g/gIl1Tr0YgRMmZjxGcLDO5L0GjYZLzdZbmCktLBTHZiBXOBZLKY+Rd+bA
 swDr1nz2UwjE/k++BSiUcOVMWn1euu1yICcHl+O5FI+XS9daQWe/WXOcZwe2LbhsnliG//vTknY
 zP/wwxOuBdEzt0/rijwLHLYX1li7I8ZEI7B9Am36Mkd6d4fj2ljrs3bZNGzU6BXEHik+pGIGQ60
 VN+AdSDtCc0jvCMvdlBfldZfuXK0Zfij4ap2ftXpIABOPTIbV7+OykippJab97j1njQCtNJwtih
 lWsiuFpj6uM29Ss0bRMhl2OzK4p5zFBlPMN6yxg8lREJiOBkEHoOJMDDuFW6i4nnzJSNe3Grx+l
 w1O6cTD+0Lzmoj6Rtr1MIkiGdV8jDw1N7E8ayOSTIYU4butsr3QYGDv3+blUZvCDKRtnjnVs6vx
 c6Q7FCVA5rvZsySokxA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfX/aXW61ge4aJR
 ylxc0QkSgKvSaYZLE8sDGPVpblPRTJA7pGfzV/hjr4T9NVqPOHgj2Cs9beWtC9za9UitFD2IoqA
 JpxcbGdAGjSSPCkOO0qOavcAF/EJppk=
X-Proofpoint-GUID: 5sGtQWT7nb5IFB9QYCDp3mFv0NSshtfV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090035



On 11/27/2026 10:29 AM, Varadarajan Narayanan wrote:
> On Fri, Nov 27, 2026 at 01:12:38AM +0530, Mukesh Savaliya wrote:
>>
>> On 11/26/2026 2:09 PM, Varadarajan Narayanan wrote:
>>> gi2c->se.clk rate is set to a value of 32MHz +/- delta by calc_rate().
>>> This results in the clock rate comparison against GENI_SE_CLK_32MHZ to
>>> fail, and the requested frequency is assumed as 19.2MHz.
>>>
>>> To avoid this allow for a +/- delta in the rate comparison.
>>
>> By How much ?
> 
> In my case it was '1' (i.e. 31999999 Hz).
> 
It should still pick up nearest one right ? which is 32MHz.

This 1Hz can be an obvious measurement issue also OR deviation too. And 
more is possible.

Should this be fixed by clock API ?

>>
>>>
>>> Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
>>> ---[...]
