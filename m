Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029301;
	b=kVJ8NkgJEqIcTotEV45X7xw9/PDcHQhIXYnyVvokoQiXrHXxEFGnFWxhWS+a8bJU+Ha8
	 IluX4hYioTy++wecYEe62SWm4KJh9sQ350qvNlQijx7T6q5U85a2tSHhJIy7JwTqqveN1
	 ZCxZ6Xn0wuReCq7N5oYyKJPUQkyKNtZPDEgmZJeGoo4VAkNc+B7TCH5eaPgXq1Rqa7kaN
	 XP/4y0OO301G29VQhLHFlv8ncqfuYzAWCeVL5cv2S5AVqnn3AQk5w0fyiUQG1NzciYK/g
	 2fq4ScdyUWld90mqz92Bbg5Yk51MZRaZQN83TpLLaiqx6B9gB14yi07bFDA2KLJ0wKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029301;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UkRFkY2MQl86fHAZ6AG4dC/2bSr9Ux6MTqvgSUPg0cQ=;
	b=JwaqrCkOQT54pR/LA3BLcxS08kidF0d9gGuGifa62GHiCWFcSIq0Jmw+7Qwl0ZTNvsV+
	 xTF/AVC5qKAMChpbm35RLl9wEKO7bG3LiehjofRH3DloCD0jsgI7HkmSS2d9VnUjltmkw
	 f826AH0L/O7oTHcHwiGDYz/sNuIqOYA7UjnanTu79/4UEoSz/XvblhYP2ScUTBgYgOwvX
	 HWwJS1988HQpuUPsDT1wtALmg1UOfmkijIiEXYWgjChl38GqZrvL64zb4v6uT7pyZ95kD
	 3kiRu/K+CupNzGSnIZ/xJf9PrKiO4QaXYBEFzAscBcBoMiwiHIdpcXTYLrVr1fW9s1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=puxJ9W4n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IqDOohlr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75D24606A32A
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75D24606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=puxJ9W4n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IqDOohlr
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU6n2Gw1639022
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:01:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UkRFkY2MQl86fHAZ6AG4dC/2bSr9Ux6MTqvgSUPg0cQ=; b=puxJ9W4n60+RmDp2
	RD97Ti/OZW0vFsizxgoPg4uSOqtH0fWiZJBa6fuT8mHocP0DExx37YLjA9K4BWU/
	u6moH+igRCWNJOhXanhv0S3X6ospNNBbzBqOAnb6vHP5oemsf/W9sMoktLxRHF47
	TV61Q92BLU8rHVGXfPNGOd2wn0cLt8LBzABkNWVhZkKxWDCG0zz/8JKPzjA+rXL9
	8vuyIrhB6VIGGBPiqdxcFKwkmoYzZIemMKXCsatrD3m9zQ2ahfy2A5ACbI426TiO
	DD8lLASyeEaQ32DWu6z2k/i8DXxIqZXrg1Mbmpctzt/Yt82WC3RtMm/KHgXFQsjy
	3N7tEA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477ggmv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:01:40 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2b1f60da7so389585137.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:01:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796029299; x=1796634099; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UkRFkY2MQl86fHAZ6AG4dC/2bSr9Ux6MTqvgSUPg0cQ=;
        b=IqDOohlry1OFDf/ZqfdpPpShSQMzFaHiOzgyoe4pUR1aZAzRWna5jqzhfhrGbizN3R
         Sj+ySeDaaWVDkxsjljbymSA2Gb2ZaBqm/rR6ORX9aW/v9wT/C0NLmS5/jrIWQNmIRoW/
         /eEM53W0dlh5NR2/tp2npMM57RC351LK5lkfUT9txB8wCVc+SET/EHh/rzC6KapnqvVI
         CnGQdFM+F7Q0vCwh12+ZBXSDoZEG72gD2aJMwkYl1hFGNXlUgq3ZaABwK0rejEe7L3s+
         9KVSmPrfWikeQerXHdJlmsmjT2gAKuhbGH46FcAQEBx0dHHI71fHryrMWado1h98COAA
         MQsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029299; x=1796634099;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UkRFkY2MQl86fHAZ6AG4dC/2bSr9Ux6MTqvgSUPg0cQ=;
        b=B7kT7yqold2Dw0qyRDN7IVVT2XWezFy3k/+BtF46ISuaNxV/8EtKdYcN6GjD6ZjPzR
         XKuJ1M9YIz68D7j2BlD9Z5WstqaQ8FwXccunszi8/vI+SDzBdvl5OiVBDZN8i7Hiw5wI
         fy/E1u9QR9oo5OMov1Q0igKoB/ZFZWXKvSotuvhytEzM51awL4/y5GJAnsip/l9DGiSe
         WP/fR4wWvVwtTEOfwQmpgTIfqIbgNzdXPS/AL2Z6igJT0wDitOOl3RdfOB3I/BUof88T
         DveiPnhjrp9tx9BQQ7UteeSGYBJyakJ09UtFqLS2dGpmxFyOVZ4Q7dbw2hOd0+BA435k
         3dug==
X-Gm-Message-State: APuU4Z/u1Ix6Fl9OcO+ttyhL5YZkcMf15AxkjUTtEKImkE6uUV/epF82
	us6XG2PaiTrtOC8eDbiGzf0Xm79YMHk668vW/o2kwVqHQ/Xiwfp+ofY+HbnGWRIMzKIhjXp+YMs
	jcJYWmNFiTL5k96CtcPoBkrh6MZz5Faare3sdnxT+KVXFs1PTpPUqodb51Kk6UX6tZdtZ
X-Gm-Gg: AZFdTZcUb5vAK+hqxt8SljzVy1knh1uu4sfUy8e3VZTqAX2XA5VP9CQoGfC5gSraOOW
	uc32rmZnSi9q+5RTERFzvwNmXDh2OdXeiQE8LQOaXILN/eI3Nq0RvvuT2FjyR+LKus35F/kgPd3
	MdtMluKL93Ig0aGjlP47xiRPAb6+iQJa9S0E3vmn+qoJplCl13hSAlIgyOQn0CA6e9W3rC+BWgM
	GlmyVDINNeiHaYe9O9N9+cpcgC72OIMsa8XJTTbsVrl5QVXdwIeyVrQidSzP8l75HtA76yOo2dU
	19w0tXPjkgI+kVqU4vgPCy9c2xYKyqGxm2WeTTHwb07WEEMF+7MnWQRIR8EfymU2/LswBsdxzaS
	lTQ1StwVqlea19QGbNuYTpzJg043BmFmh4a6FMEMIShj6KWgRzAeZ7GHvIyy369ACj5Ra288=
X-Received: by 2002:a05:6123:59c:10b0:5ca:7731:d376 with SMTP id 71dfb90a1353d-5ee8b009d61mr21966133e0c.5.1796029298828;
        Mon, 30 Nov 2026 01:01:38 -0800 (PST)
X-Received: by 2002:a05:6123:59c:10b0:5ca:7731:d376 with SMTP id 71dfb90a1353d-5ee8b009d61mr21966081e0c.5.1796029298366;
        Mon, 30 Nov 2026 01:01:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc6fb3sm1120806866b.62.2026.11.30.01.01.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:01:37 -0800 (PST)
Message-ID: <60784dc0-fbd5-4f76-8b6d-d80fe5bd1a9f@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:01:34 +0100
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
Subject: Re: [PATCH v3 0/3] msm8974/wcn36xx: recover Wi-Fi after a WCNSS crash
To: arapaille@atlr-engineering.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Luca Weiss
 <luca@lucaweiss.eu>,
        Eugene Krasnikov <k.eugene.e@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, wcn36xx@lists.infradead.org,
        linux-wireless@vger.kernel.org, stable@vger.kernel.org,
        Luca Weiss <luca.weiss@fairphone.com>
References: <20261130-wcnss-series-v1-v3-0-d8fb64bd551c@atlr-engineering.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-wcnss-series-v1-v3-0-d8fb64bd551c@atlr-engineering.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: G16v6J88O8mNHip3k7Y1XeGa2xvvVirp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX7VDno/dyYk6j
 O7U6kX6nPL5ywzBGsjAEuYm6Ogp2MQ4kPdreVLCZLBwyMumQ08s8jC07WEBBZgxWoM98JFVlUG+
 Uy2EU0MdWYUGB+KhNg/LQ9uE8/gH0YA=
X-Proofpoint-GUID: G16v6J88O8mNHip3k7Y1XeGa2xvvVirp
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d3b74 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=ijiOvS2nfZC2uq_SahAA:9 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX4Vfqw4VLyqjY
 0nsESEcX3/25fsLy6k8pALiNx44Uz9bBvHnKEA5zZ01nOgD5nO55bc+TCHLQpVOo1UH3b7tx0I5
 NgMSg54pU3MrmRrDUDWBL0Ev3nUgw3rYfB/dTOUcF/AWYTyrY2xvI087iyEhoeczp705LEthy5J
 zsMPs+h0Gwle6Al8M6/CG8CAWq/qaW0ZT43vgqij5l9QymBxVtXP2jOBt9rZdenBYaoON8c3GLg
 ozINCGxH/42bYx8z+3c1s3x+0PKLkSXLYcEujn2mM8VFXsPrsrToF/xNV38+z+qZRQxeNCW/tSm
 tx0eB7NI8wRm7YPRfeW4pHNu84a3knCvMdvow6gy1R++hgRf6DVteKvwW1ZVIPVwtpYxeirIRbg
 z9Gxt5mW7DYOjlIP6zlbYrfct+h6+bLkhQ6qT2cRDFD1E2UfH0UGcZpKKqsaA6XBxMPSP5spSfd
 Oe9E+S4hgTF/0WKUWaw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300035

On 11/30/26 7:22 AM, Alexandre Rapaille via B4 Relay wrote:
> On msm8974 the wcn36xx re-probe after a WCNSS crash fails on an IRQ type
> mismatch (DT edge, driver level), so wlan0 stays gone until reboot; seen
> on deployed Fairphone 2 gateways.
> 
> Tested on a Fairphone 2 (6.12.113 plus this series): 10/10 forced WCNSS

6.12 is 2 years old by now, the driver might not have changed
much, but the kernel around it has. Please test against
linux-next/master

Konrad
