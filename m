Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504258;
	b=f142mM1ZJNcY8Doz9bPwFyPhsu4stWSSJT8Fd4AyNXtQ/cEFS9lCItcqugIlA+6c/8HN
	 zo1dmvms5ta6QA+MUATkhXYNRh+kloRXQ2NcfyPnEoqusNf6di1MLE90vuoH7wBAdEKD9
	 64Q0wFI31Ih89XnE9nxKF1X/k0+zTZzjUFRA79SN/SaGn0vg26oQQMls/uu5Z/nQOH6ae
	 RabvWLrkIVu04dH7ixxFcSMdBpad/iZ+BGzt1gLaiP0uRqGEZ7nLAgSvNZmNVmjWXkQmH
	 ER3eeH7U/w9qhNGKTcuo3NENaDWkXYMnEOpe4JkOusTh27w4IdPXQ6LaUWU/X4lze/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504258;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IwmPumR2Z7T+GxdTFNv+jglE0qRYnzPBHJnIwTZ02q4=;
	b=UbnL8gP1yXZxe4U7qPvHXRbx/GI1YGGixbjjjAH3dO5fOr3w3K+vipaVCKVxD3VIRiIy
	 z42I8H+bocKD9/hoqzqhu9RKNxdjboSPaWgFYxsl/pdeAsYe8SgG/qrbNup9FaTfEEqeo
	 O+MxrJu/zyBkvUHbyRfIKbOm0gOk9JwVgPSvT29wPCh9BzGgAWeFu9tN6lIwTc2KHTNrz
	 Jc5diuKoQbjT4MTd4Q8DZn1ARCb9ftm+xGlizLshBqeCri9o5AA9zeY6wF+xHUlQswUN4
	 FTgAcCYN8DB7DdX+tnytyrt0r1rjTVt3gHA9lh16V4kJNP+8BYdvAJ4FczaKbiKvCQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="AZFPt/Sc";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PXuEAw7o;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDDF9606A32F
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:44:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDDF9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AZFPt/Sc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PXuEAw7o
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cClg2944082
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:44:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IwmPumR2Z7T+GxdTFNv+jglE0qRYnzPBHJnIwTZ02q4=; b=AZFPt/ScxMaDfuaT
	wgdjfEzbNibIBQtHu0VJUAbLiq7m4oCfpqw7/EqT45dH7jXxhgVmQ+tCBTMCZ7do
	l1q8XbGByUbnviqieQ4sxnduARa6vJa3/O+Gs6sPrgbh2oeYIdXPpV0tsDWkmovF
	2ppeh/+VhlxoonqfSnbMPdMpLAgX4/WYxExQ6HGF6TTJe1PsqUEmBWcKH0Ix7I1f
	SGQw5R5ZNcbw8QtOrl8QNQXwKtDUsZnD8Asvzr47rHS0Ilkvm9oLPbPwtxRXjVz6
	ORqZWFfhjvPt9mDE4fkskpGHPfKFmVN0EgADSoWcRJGVQjbN4h3pa9VHgvE5Mqbv
	ZX9+gw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hghqb9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:44:16 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-550b1b21674so1460321cf.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:44:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504256; x=1798109056; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IwmPumR2Z7T+GxdTFNv+jglE0qRYnzPBHJnIwTZ02q4=;
        b=PXuEAw7oKryjBbBoukjivozW7In9lDHa2JkB65GstsVYwbrTAZhn7uLvR1CvJiv84Y
         cpTgfO/kFkX8Iad/7+hmJEw+9KvxWrm3XrN6X6YGXhxOc3cIFCf/a4Dwsqa/hkT9LPhg
         O+Vj0DCoychwcrcUZzU5gXM8BcU35nTlHhHYgy1KIr7mKCJa9/l5zb3cpd8lCeu8rX7+
         GWvQvd3DvxF23xl4wUTgzUptHBrZKEfWL6yf27gAJXUYenhe+ZAZJF2e3NMIVu/18gNF
         kT30fatFUKNjlNw7zXEt3wZC6JfC47/Sntnfjw7fDA7+DmkA2TfbO34ptNzHJxR2+SSh
         21qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504256; x=1798109056;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IwmPumR2Z7T+GxdTFNv+jglE0qRYnzPBHJnIwTZ02q4=;
        b=QDorRG27KHB5naLxkaLOD4vN/FpCPEu/DluUwf/oezXBgei2Kl5rjchsqDSBD/5Pg3
         J0a0r9vskfOgcY5JxTR9gIx1M2OPOcs5UT2wcPXFlsvotSxnt02HC3sm+lpLJIrAMqkU
         x/mKaPjxIlYBs/boNsQTTblL4OwUn3GYZoEI/Omr64o4DBZ8tsrUxpQhVHxVN6JanPM/
         cMZKzrUn2anWdSHZtsekqqDNCfChOURA4el3aHvPXEoKi6LbhTBkedA3lMfWfLrYiUIm
         FyWfNspQTpBgprknqc3jz4ff/kSYPftbDdqcF2vHI4qqQD+CeM4Ty0GVk927wLjOgjb4
         eFIw==
X-Gm-Message-State: AB4q+uG9UAiNS1I9XKMJttW1WHX4q0htfDuVik3Ea6Z9sZlXCGtChgMh
	hwwPNaLocR7w3wSjg9gmcSkuYc0cu5vFoGH0vtlsGfixeo5JWlIc0w3M6jh64/RQJV+XbO6B7Sh
	VhXFVYU+FNZLpgUJdtoJMjAwdySQrkO1HRa+EBH5hEec0P6DFXL7EjAUW3UxqAPu8taEm
X-Gm-Gg: AZFdTZd9KWkpnwikSbl+7ciAT31kqo+85qc3RTmyxPEKQeH6XFDTj1tWJ2KrAwn1K+l
	XhgL1MGsV/VxHPN/NPeGSF3roARptmU1wGjyHif+88gm2BkuaPcW7omOMoU8ZWHl22eMXsKIPFY
	DE4lBUeM5IG+jVzRNCH+Tft57n9y4/lOJJcdGg/+kJuQZ0V/njncdNN8kkLPx2xdRk9HnlsCcBf
	lZaQZrHNcArtFYISk5bnpgYoAblurrVDi5OBHHkmOXRzEISpz0qtq3l578gZO/FOg4mKOgJpvw9
	lwbng4YhwY/JSyrC9iHskKaTNT7rqpq/lk8XTKnRBQzeRgxqehtAVNLrff+WLYtVSXipl3LA3bH
	C5v2iZFBiluVBVCf1Bl16VDIitXbyG/GKtUNObwrR/9h2xIS1wwf/6cFl+mWTlpHchKq8BPboPg
	SIRw3omA==
X-Received: by 2002:a05:622a:4606:b0:55e:af8b:e726 with SMTP id d75a77b69052e-56050a55edfmr17737131cf.5.1797504256071;
        Thu, 17 Dec 2026 02:44:16 -0800 (PST)
X-Received: by 2002:a05:622a:4606:b0:55e:af8b:e726 with SMTP id d75a77b69052e-56050a55edfmr17736851cf.5.1797504255639;
        Thu, 17 Dec 2026 02:44:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650f89sm2672313a12.12.2026.12.17.02.44.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:44:14 -0800 (PST)
Message-ID: <c7b8278c-7923-4a9c-a3db-93197838803c@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:44:12 +0100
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
Subject: Re: [PATCH v4 02/10] arm64: dts: qcom: x1e80100: Add CAMSS block
 definition
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Lloyd Hazlett <lloyd.hazlett@gmail.com>,
        Liviu Nicoara <lnicoara@thinkoid.org>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: xZ7Yy5A9B6FzZhwMaIECu5mTkxWgqUkH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfXwzEgoRSs2xIg
 X6PtIDe3X+hki2BpLQ+j8hXDG/y/KUCG7EkCuiklIfbLYu8F/MjQdNHCG655rgcxKaHcj7pO9Fy
 KH7wuuNAtAqRjBtszSfWSzW7krAglUhlRb4/cih3qDquzHzJGJ7x9BU9Nh558fFjvp49XvoryLE
 HdiZa5gQVeVPUBfiGPtGz4Iz7YbJXcRayNvOj0S7oFZk/xTlFAf1vv7CGibZI7SKW2+Cb8xIVet
 w+dyoSUhWLj/vPV7tnPFX3ruKeiAuygTJH4Jzcc4tfdZeSqmfceXxSAFPlhIY2yUA7Zg5+W7wTt
 DRXGDC1itVEqvIDKmXYQSZR9wjSnLK5rqgBV1btvG6cbayAcRYRLLCkTdmKykSc2CSJN+i9S+Ar
 Kk7q13z/VrBBXJGPR3ao9tlfrul0EBWiTxXt1hT5hB62T32Uy2VOvPQkYevLQK91slJnQSGSEmy
 YSCLIm7xcreguOrEoCQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX/ZupAl30tiRD
 c72yl8qO7jpckMtLTRlCGW4OSzKFfDR2xaT0HU5GZ8fvqJvwKEadvZZ1ESH4INwCuAyBrIrzG9u
 FOghRNEkKjETSvFIWLt9dWs8LZkpUpw=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23bd00 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=KKAkSRfTAAAA:8 a=pGLkceISAAAA:8 a=KOsBq0R2AAAA:8 a=EUspDBNiAAAA:8
 a=JrPdWQzYIH35A3UKWxsA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
 a=cvBusfyB2V15izCimMoJ:22 a=p7IlednmDx7li90OXeev:22
X-Proofpoint-ORIG-GUID: xZ7Yy5A9B6FzZhwMaIECu5mTkxWgqUkH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

On 12/8/26 11:23 AM, Wenmeng Liu wrote:
> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> 
> Add dtsi to describe the x1e80100 CAMSS block
> 
> 4 x CSIPHY
> 3 x TPG
> 2 x CSID
> 2 x CSID Lite
> 2 x IFE
> 2 x IFE Lite
> 
> Tested-by: Lloyd Hazlett <lloyd.hazlett@gmail.com>
> Tested-by: Liviu Nicoara <lnicoara@thinkoid.org> # Dell XPS 13 9345
> Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> [wenmeng: use RPMHPD_MX for csiphy4, which is in the MXA domain]
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
