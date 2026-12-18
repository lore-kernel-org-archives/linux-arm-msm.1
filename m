Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589106;
	b=urnIRU4SnpCT0YZGIRCqNDmG7/VYaEucRxhDlSK/POBzTjHGL2hNSDs/gKRcnmDlcGf/
	 GiqzOqvo0OMRtYiEs2bZ9tcXuFhH0yJ5w5mcBYyPGguG+wA240tfdlJvb7siccf750dmT
	 JQQJ7FTkpyOSzmH/Z2liM1ejuk+YVJJ85vjqQp3Ejz5DO7L6IVIHNQSP5UEiep5VZ1VGr
	 s6FNjb++b39oRTpZO37fZ4+/kdUuQ/gxUz93j16+E02VgcjCfcV3I0edqNIcwDzT8BT5/
	 eXB4SApT/EKZx+mjxsMxTPN+BKKbPWZonJH1//cOJJkgivsUsc4uVYD6FqEdzEricNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589106;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9GNCw7wq8fYgBAOESL1AkrGEgPt63bzfFF9Ub3nIjXY=;
	b=maxnsTsT55HywEXlQ9cCb/K23zI+9RNI6wFuCaiXhWpIQ+baQb4yx9wu9XaDd/qFk4K4
	 S3cIgIQEnWIX4T9qqTDOjNQ5Hb+v9nBeCC/Oa5VKy/AT90o5wUwKc4GAwIWZd+gb2pQHF
	 ZngU6AdCguvyVHTiZdTXeASL35CwM0uMUGusNm/9krz6TodUEerfJZkc2TSAcm8p8GB+/
	 7pjv/xAm8EpRfbHSlA4iyDPXbtT8+WJMpi4MVrumsecymdut+tO4oeBR5ovfCaVu1VDvn
	 q8UBI2IViaKiPbTbVzqh8JwI8Jv8mVl8uLXRQOaMCGgZ+DoM69YP7y9qPDxi2kyKw+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mFHd9t9k;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CFhagg2x;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DDDB606A32F
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DDDB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mFHd9t9k;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CFhagg2x
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIA4tlk3006894
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:18:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9GNCw7wq8fYgBAOESL1AkrGEgPt63bzfFF9Ub3nIjXY=; b=mFHd9t9kCltz3BIT
	S/Yz6gBYGoaWYw7MkzDfivaF2g8lmldW9VA9NXWBI3LRCmzrOvhP+xIUXF6Nq7HI
	xxqtomOJamA/i0VKiUBVSuA6uaWicMxFbmKJnKKtNm582tKoKhc/yn/EwXSDJl6w
	kh2yzD/EPyu+Y1GAgIA6VcRHATcpOfFAgm1SM/zKfepZ0AG0Qa60uiST4Dy78uOs
	Y2BeRyAJ03AEpBakWaIngv2p32VYOp6AkYViir3T8wvjges0Y8l2yb+A7C46ROvm
	D6SEXkZMeiQzUtHGjOvrnHEU2v8BpP/9ySO2ANhrRxHnl8S0SA6okat0+9UCJ/Ug
	Y4d/rw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryg1wu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:18:24 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b3ed724ecso53290085a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:18:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797589104; x=1798193904; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9GNCw7wq8fYgBAOESL1AkrGEgPt63bzfFF9Ub3nIjXY=;
        b=CFhagg2xfwI6+TillcDg/HOqKPFKYa3ocymIKku1GkVRdKWX/TWuSJj0Jyu/V4xR8e
         LyP5ITDkXnAOVKKmI930mrSuTY/sB8sKZk9V18kTmaButyfWr2hdUIO/ATFyY9WMnRxW
         ilbFe8UVspiO6ZLpNtm0T4y+i++cUr6D0pwRDtG3vhrGD5L9JasWFkXA15fhT6NWEXU+
         cY9W2GDIi5K7wBrTFxUu/UTTWra3lc/vA0oY0coVGffyonyOyQQZVu0KhstE34KMlDJa
         PLfCgumRLLKFmMv6OuQs8ebv6i6qlwEJ9+HCpXSY27Iophkb6Cd8QlCiKDmo5i8iMlK7
         eeuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589104; x=1798193904;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9GNCw7wq8fYgBAOESL1AkrGEgPt63bzfFF9Ub3nIjXY=;
        b=LzfLgd6cn3v5TC+BVDnb32DGg7886VWJiBLbnLX1yZpvgfvfeH7wVctEUuhSW/zHkY
         LO0f/91bFZ+Hp1BB2+JCMeo5p4XiSSe8Q+9dwp9oS5M+NJ/c45eEqpE+fbvy3M1oEFpT
         Mq33oqd/yLrJk33/KJPWXGDfA8hrKsYXFKtgp+nJSa1vxbapuLXdkOc//DfROMR8Vvdy
         IgziWt+4AaVZtCeHrUBtHnEIE1Vt6TFhruqTk7BtUjf5+nLSuo9VlRbje8YxsrJO8xbI
         n7ZlB6/K4nEiRdKed1SyLVU6fmnJ+9zDmmZTMaxjC8Z5Op4Q+9P0CSw5S4BiQFaaR3ch
         qWfg==
X-Gm-Message-State: AB4q+uGvsK4U0R09QyyVxG+ImdPE4b73VPOw1XGk66ZvfttcNd0TYP5s
	MR5oMmMr15pU7cNcRWDeZ5SffJUxN8ZRbirF1fceavpZYXbYiwFeReTgQawdKjvVflZHU7iy7Fy
	QH32iM66HDD5HlYUVAeeUMEYWwv65KU5FiH+1NBWwV1oCxkGkJUdaeV4I1B93UYljkZrJ
X-Gm-Gg: AZFdTZdvLTmdho7TNu/EtFCeMvv0CtA4/uWayPUGsox2V8Jthc/gJ/I/8/7wlr5Alr3
	4mif6R3j+2wH6tLwGSego8rw9xgzqciNkcLMgCcEZMGl/7FbDkbJw3K+QCs8HQDCZo6rrGtojby
	9NOg+rKbJCFD7etN3zW7UJ2Keiny78tAufCsCoxOhbiueppx460LugA4oBA26r4KcQRp5uFE26x
	9VfdY6Hk5ziSW5hvmSPL/JDVDUcRctRyw8bQcHGBCbEb0eNGppfMo7octk1FIcq3CaWwgQtCbJS
	z8leo1VOfIsFA/D6I+99Whdnp1idAh4/GYD/bsj5P5qz9K9be9p4scG7EzeGl/B5AMzH5QDIqmp
	Wfk422N7zpqXcUbhqLboTkgh+Ri6Vrcgzs50nwoi/BU/Q0eblYshLPe4eZsJ4/9tGNLiX9w9lMk
	Io4BI+7w==
X-Received: by 2002:a05:620a:2149:b0:94e:49e3:b32e with SMTP id af79cd13be357-94f11d0f3b6mr864948085a.3.1797589104401;
        Fri, 18 Dec 2026 02:18:24 -0800 (PST)
X-Received: by 2002:a05:620a:2149:b0:94e:49e3:b32e with SMTP id af79cd13be357-94f11d0f3b6mr864944785a.3.1797589103881;
        Fri, 18 Dec 2026 02:18:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3dc9sm249831866b.74.2026.12.18.02.18.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:18:23 -0800 (PST)
Message-ID: <8be2030c-a89c-47ab-bd58-c4ae8132785a@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:18:20 +0100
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
Subject: Re: [PATCH 2/3] regulator: qcom-lcdb: Add PM660L support
To: Alexey Minnekhanov <alexeymin@minlexx.ru>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261218-lcdb-pm660l-v1-0-8c4a50f55cc3@minlexx.ru>
 <20261218-lcdb-pm660l-v1-2-8c4a50f55cc3@minlexx.ru>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-lcdb-pm660l-v1-2-8c4a50f55cc3@minlexx.ru>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: WiypdHGUUg6ZIRzEbGenMv8tlynVFxtk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX1p7K6iqy4I0k
 Zn6XQx5MHlh2hbH8ip1INRNEI7SDsU0GyXOj8g9nXNQoTVjyqyu2lJ6Qa61FKajWXaKnKbp7Zla
 uXKzcblKI+XA+Wygjq7HMXTnPH90lQewI3VMiuq9UKiVrMGEoghf1xS1lcu+aon4oN8BtokW6iN
 rqVLliz5UDkMiHQg+6enKOew6q2c2D4wjCpbhUHixQb6K8l0FIP2SE7eDZzTXXA+IBgFq4CyV24
 9OAfj/6B+fBNuwCmD1OiyYYi/GJnox0yuXwOAih+lP0VqNnPqSdVj/pWXa/1cJfUSyrYj9gUo5G
 8//hJbZqgQ7aOe9ifgy3RpPNjYB98vH/6wplHuXptU6HqFEGCsMW16BAtmJNE7NETIX5FdWjuDk
 x1AzprLySqkGjk0deLHPpK71QsUdDHymw2illBlybYl9NuiEkddgwh7pmlMuR1I9DWFQ3OE3WkW
 S5vt1a/JjmA3QZR/NGg==
X-Proofpoint-ORIG-GUID: WiypdHGUUg6ZIRzEbGenMv8tlynVFxtk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX9rQBNfaQSrIp
 YUF/q/Y23W992u+ruIfc7oZNgWX5ebNDwh/2dEpMuArn5/5YT60U+dd7/gEtrIbX/xmMvGporYT
 WdbIbz1SyqdzdqWwG6+N7fpObQBHlKo=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b250871 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=3cSbz28Z4dSJTCNOC2YA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039

On 12/18/26 9:25 AM, Alexey Minnekhanov wrote:
> The LCDB block on PM660L is the first generation of the hardware and
> differs from the block on PMI632, PM6150L and PM8150L in several ways.
> Its boost converter is programmed with 50 mV steps using a 5-bit
> selector, the maximum output is 6250 mV and the default headroom is
> 200 mV; the newer blocks use 25 mV steps, a 6-bit selector, 6275 mV and
> 150 mV. PM660L also lacks the LDO force pull-down used when disabling
> the newer blocks, and requires a workaround around the module enable.
> 
> Make driver configurable: add a per-generation configuration for the
> parameters that vary between generations and add a separate compatible
> for LCDB on PM660L.
> 
> For PM660L v1.x (REV4 < 2), also temporarily disable and re-enable

I'm not sure these would ever be in production. Can you check pmic_array
in socinfo?

Konrad
