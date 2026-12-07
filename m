Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637230;
	b=yMUNEAyq6wU6UoDyqy/lNQDtnPZUpUS0qpof5/46wqwECw9hDQ3odek0qdtkP7SOnUE+
	 8lJPFCmD4X1Sp/WauXOCSU1DdfcGqBhlWcxhsyhjPaCT3wPHpu5XdgxOP1y3vnLZWOv1D
	 ANqw9T3QQDWiLdwGHER3ccWlmUh1OuiPgycYMcvQAoqm/yfE8BvoFfgfLE19PWdAwwCsE
	 kay5qpa6hrD3b/naFwOQ415yqOPJ9K6Tx8O4ZFKJVKj7InKmFg2ebxaVIe+LtlsAx6Dr5
	 +DzCoYq7aFx7Pex8QDnQGLOVX4oyr7BpD8gwN1rjnlE+ikT5nayFmLeQwjsozh5+imw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637230;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ko+BpGvFQkwpcZ2N0LsKYqO1qKF8HVxilseBJyRnkbc=;
	b=mmI+QltnPWpFpuQO4SpmxqR4Br2DhtZve8qu7GGCuK7/jnVb3RCQfzRYamfK6L1lUawf
	 2RzLy5KbhzgSwPGwLxys9F5SQUMsTFeadqG0IyKpqnTUv5mmiuOU22TqPAXZY9/48vv+f
	 scHYwPTyeDwH58TX2Jv5dxZXdgCJa7WSygw483z9wJiTo0FvQ0dfQ1rg7iCF0K6L2JPhr
	 2Ehy5PQ09KdqOcDNRdWZUCLLMQ4KwLZNCHKKWT4o8jnFXP5gKuopTmPn+/Mh30ccWHBlV
	 mnOZIZuQoV0PpFItuAV8zYG3KQT9MmcKzAHrGzL20UXDJCopyWBM/ywHRxHm795h9/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kFdfkNW2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TA5PDuPo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23D88606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 09:53:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23D88606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kFdfkNW2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TA5PDuPo
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B791Rd84066825
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 09:53:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ko+BpGvFQkwpcZ2N0LsKYqO1qKF8HVxilseBJyRnkbc=; b=kFdfkNW2QPtvpoyJ
	HD0VvUBO5daAXEXwxSh/cHLDPSveK8ewz4Du3HcSCnUjZqfbqgzYM0plOeWp30qg
	rul4nvOZ6CBIK9qpFl5sAcPwPuuL9mT7ICXxDApKwe1lza+Vlhmdzns45I6gpUV8
	NmRuTGQX4LFmHn4aTAUr/sYypspQL2gXVI+20YwWJRKXGrfOElGewFrvdBV9HmwH
	q0C54EWObHAFS6kTaBB8gyx0euioe2NsKFdlQIO8jNJgaPv0dwV+B9CYIBJIjelH
	jng+ECOyx1SR21K3ZSsrCpyHPX/YIZ+AeImXibtBDNQX4HiZBiEIU9G3vGHikqQl
	QrRVAw==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8g6u3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 09:53:48 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921d23dcf98so9650006d6.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 01:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796637228; x=1797242028; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ko+BpGvFQkwpcZ2N0LsKYqO1qKF8HVxilseBJyRnkbc=;
        b=TA5PDuPoO4xKaWEKtPOovrLuGYK557YGbeYh+7faUbKpBy7EaV8NF6VME2dSFBnpwc
         s1Wz6u8BZZJqxfCrHetgNVlenoZiiLcNtz5cU8QzRmipIP2NY7zEfsvS8H3siWomUOxq
         8R+ozXxG16aE2prg47RBKM8RhpAXulX/PMqB9o8mtBKxZUD3Y3+M7dwT/kOEpt66W/Oi
         U47iB7s3QHwZT3fKZFOGw6ML1LQTVMnyQ8r9inTODDuZSj6MbW9f0ZJ1LYpt49yR+2GL
         JYLrmLwWWs7fID65Om1jHFEhqZEp+AJw9TLo6/CKyGm7QSv9RlsosKoaXDgYWgdAlYT7
         5pgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796637228; x=1797242028;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ko+BpGvFQkwpcZ2N0LsKYqO1qKF8HVxilseBJyRnkbc=;
        b=TadBxHB1fBnIrFusld547X3hArmgQxBO0drMd9jNEOCe6vImBNhL6WOGv0gbdYLLBt
         wBKgMo+uZT3l82kk5Sd/ymb+b7DnrQQnp8XseoXH4kbWWhOJJ7Pumul3uXOL5a4QXAn+
         5YHp2dUibykP0MPeiYXDioCvgNJmuRjgG9pBchgN9ncc3pB1GSW86ybZivNxjR4D/Isp
         id6o9rjHn0vwpkSYbldLrc0FMMten63yrvfRMJCSHkwCZjqZSJWqGuJNqCpuxCpp50Um
         hoA7Y9/wGm+TbrgS3XhAJhpOj8RG48z4S22j2l4hhowgq8eZVxiwszLTWuzur2JEkYa1
         yTkw==
X-Gm-Message-State: AB4q+uEKiVz3J1EJeu0gqYk50PSCo++H1OxojmKXGEpJfBc1Na+rasPF
	0Fd4a6m8QAgedzAM4fw07uTjCDUacC5Y3aejajg/dCrRlOzWX5Y9Mf5dfYx9SouEbyg78MQY4F8
	xmN5RkGlUiQxe85KaioxJ5XDyQfge6GdZK6Ib0NPH+NQQCICJbzF/EWk/I0WUsYre6Rzl
X-Gm-Gg: AZFdTZem2DUXnJm7GLxg9OCYvjVB+4QXKgek+pMGrlpvFo+FsoUKjgWPp5/oAR2P3b5
	fsAVXQFS3clA71WK90RUeHj1TfKmaZ4Fn4uwOntPnLnc5YuCXXW4feEFx5eLnFXPfg+t+NctG0N
	xPjPXkriYcQfCKBlLvzR0bRdCmKjPafn3GgXKY3QVozaqIiZexhFa6C7psXARwRgyB1zaCEDqW5
	pfQoDxO2AKNx4NZzWSFN80jsRhhg5qQDlcMe0WzYPdc9J4quFH3bac+z/wTGuyaM0NmtOdl2Z2y
	71AxzX4j9JN/m5GvVWpUYcLKrzHrov1FVdNxd2RotORVtMuNV2tvX+mbk3/vY8BkZjw+AJphk51
	5thGYdRROwGeVQyXl7UwfqH7rOIyirqovig67hYNhGaXtEweA+cwmM5eUcbz6h088bGt70Q==
X-Received: by 2002:ad4:5c83:0:b0:921:38fb:3be7 with SMTP id 6a1803df08f44-921efd19eb4mr157379276d6.2.1796637228014;
        Mon, 07 Dec 2026 01:53:48 -0800 (PST)
X-Received: by 2002:ad4:5c83:0:b0:921:38fb:3be7 with SMTP id 6a1803df08f44-921efd19eb4mr157379026d6.2.1796637227468;
        Mon, 07 Dec 2026 01:53:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b438430sm409349366b.70.2026.12.07.01.53.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 01:53:46 -0800 (PST)
Message-ID: <d1ac128e-0f2c-497b-920f-b32e50b50fab@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:53:44 +0100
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
Subject: Re: [PATCH] soc: qcom: pd-mapper: Add entry for Kalambo in pdm
 domains
To: Pankaj Patil <pankaj.patil@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
References: <20261207-kalambo_pd_mapper-v1-1-21e8022cbf79@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-kalambo_pd_mapper-v1-1-21e8022cbf79@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX8gkRrPcvBkH2
 sOTGTxDWrVKaIRnJoitw18X+y2mvmcJV0LWuS1GKd3Tl3JHQvhxeqvE1SwLA2vbX+G8OH2InJpt
 dGSm1kBdfu5Xej5cFKYd5h77AyhyOoc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX20R0KlOmLWWR
 Fsn5UqP9Qxd7POvsdriIfxAbE9Q3JlbDF35jkTQNHAT1/51Heivt9RXRH/xinoa1MAEi4ceZK+j
 rKVu8/PB84dNxMbvJjPht0bz/mZx3WlJ46g0pM/9ZwJIsQ010RJGwJHZlAdY+A7HM/9Nljcanq1
 LcrxG+mpgNklLpBWMFT7BDA5V0VsFpDCycRIOaTieWSLfZf1HFn2ngV2T6ggo/se5LLaEmNIHIY
 jrLUwf8+oTbvoCYSFZl4Pg5NWox0vSOZZmZAgQSqKIExBpXj07TZJBvyd48EL60lPL+katk5NjO
 BePcOacy9oSwEO0gGZ/0RA4j5pzZx57KNR/9bAOElwqL2MTCO3FrV6oQlZvjQyANWiYp6PT142r
 Zm/8pDf7epqFzY2Fy/Ynr66QvsHWuFbQwegka6W3YLEiy2OebQb16Ibqa5KcOsIOb4mvWTcqkfI
 fUAT5Y07Okv2kSOwjWQ==
X-Proofpoint-GUID: 0T8gRxHWDb8AuF3kCpkzztnjfOAuPt9M
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b16822d cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=KJ4hAyhKDoWPJ9nur1kA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-ORIG-GUID: 0T8gRxHWDb8AuF3kCpkzztnjfOAuPt9M
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070029

On 12/7/26 10:51 AM, Pankaj Patil wrote:
> Kalambo is a scaled down version of Glymur SoC and can leverage the same
> pd mapper configuration as Glymur
> Add a compatible for Kalambo with Glymur domain data
> 
> Signed-off-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
