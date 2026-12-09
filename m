Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827479;
	b=Qp5zQ4g1j11BpveSXMEet14txVDPvW/+1qyPahLYNwh5PqOi+DwdYMm7wr4V2vhmEzxL
	 OWy4hqdp+jKPM8XMgVcEwQrBzUDyYIX7pzHgTIQZhPcRw8hlaWWgfnjxlwM2egCOY0oIu
	 rMKcOI2+cLyuZKTNalMnStac+Yp/q/Kkz9onVvMvBdxoyMGoA0SDbd/2ca+qBWCfNr+vg
	 qUnYGCMe2v/X4ZSRplxog+fSicHnzeArEaYzysCjWG9QOVyhwOMjqt6MLgdJzhRNIYmBL
	 6sN5j5JIWKXRw9WdPf9+hvl/Kz3jeJKssYKwIQLT4xiOQMdzKdXgU7kj3BgTqdzkpVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827479;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UkXAI1Yw6dquPnubPXE6DXDZv7mB30hBnqgS7bAcBA8=;
	b=uFkDrenckfQj9qJTJVg61DvnuJaJCc3t8A6vWLVSKKHLJwzvEj6yZZlfWm5aYqXEu9YO
	 sX/OYMHzfHGnTQXVthLPsDyWjUCjxLL5QZa4DH+hEDoyMwI99rc6JEgeNSUULWZ1y6Iw7
	 KAW4ETjEFPFVqInhTeDqvJ5xjV79mkybQjOGPT+wOjZF/AVoa/3VCC4t+3DB4y10Qu0n3
	 7tk8qs6V2/PZ228ti7jNmIV41hGYRZtXge+Yf4HxF5t6saf7GqzOtR+eyB2FcUwQY+UAo
	 a48zEBAXySFOI9y+1y0UFn6dfBY/nDvxGdEoJ1SGGR/w+WNgDXgiu0A3C2+BmJYxVng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BvSiZ6G6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W4ZpjmP0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDE0F606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 14:44:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDE0F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BvSiZ6G6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W4ZpjmP0
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EMG9u2019489
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 14:44:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UkXAI1Yw6dquPnubPXE6DXDZv7mB30hBnqgS7bAcBA8=; b=BvSiZ6G6ATYVFqNn
	ZojoEeG1lTumEKoJH58klCcAv8HR3qYayzMQMzvPKrntfjbEw4V4s7gCJTbJXOM4
	szVvtPztO/Ka3/vmdjR+CD5XCnZsokTWaNxghjI4g+wffJMJ3vrxa+5Qvy3Iiy2e
	a3OR/y5Ug3rGcfEISEKdWfArLfTlWa2SMsmKvNBqyR+JgLoCDYkmWd6yi6AxfhQV
	hzbkIYPnboyPlmmXkg/Bk2++kELKTdXSK8U8s78WQOtJeT55nEJDwAx9Abea+svr
	C8xP9XwkAtPzSf1u0tRCwS/NwjANfE3cIK+D+JJLon8Eosa7rcugdhBgOzUQuGrx
	3IFdJw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pn83mt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 14:44:37 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94993a54a73so21584985a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 06:44:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796827477; x=1797432277; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UkXAI1Yw6dquPnubPXE6DXDZv7mB30hBnqgS7bAcBA8=;
        b=W4ZpjmP0L1/Wj+4o18QoaVlIZCxGbfxkNiGsbSuL+CR8Bze3qmm74dDlgLQDEPIoc5
         2SBNWlTh4f4ekZN7xR7bNpOl7EkooWgd3ZLsLJ9nXYfmxGmM/loEzulQHSLIqZQI2ZiB
         FFJUPpNcCOazhrg1jU1iVae7EC5faqMyVqjSpFQDeM8rVLc2vflkQ/w5Wzd13e3mR7sM
         2qQjNjNY2UudY8YUzvQbrK2DFfaP3bfMKX9y9Xjqfewx4tE6eoKLjOMCmZkBDfF7nPuR
         7JX/Hl8HWDDrr8ard9KX5rWL/EMbZQynRjw+gGK5sJMaLVBd7S+PLD1HsAy2cGeLq4wN
         zwqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827477; x=1797432277;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UkXAI1Yw6dquPnubPXE6DXDZv7mB30hBnqgS7bAcBA8=;
        b=kLKyIW3wvyhwW+1CMYDQNZAq4Y0UNftX+Jv98Wn6mD1zBebS4nCbmlyxUZ7gGxzwSD
         mQgmxuIq1ORazQX08CLUUl+PXhQeV87xmJv/yFBIHTrOcyzNKkGtk/HiKeheT+vips+F
         Na/osBePWC09lgfv5VJ0cfFuCyI8qqSemzXiPnoLmp2iPYVktMZQVVfWoi6diAzT84YN
         VGo4sBnddXEd+Xzglkivkdb2N0A9s5oCfJo9xMfrZyZQNwHM1icKPg6mJ0N09dHC5z+e
         N/E7Oce6m1hNGIVm+DC5DdkWmnNxWK4HcmTsRc8wyInMd9HkOz4gFMwUuL8yjeTZtjxI
         yzZA==
X-Gm-Message-State: APuU4Z9k1zCvi/aS4j7h+wdnohN2g6w9AiBH7u/oA26GYhY4eHnSjy8e
	L3v9WR4Hq+gTXfh/pjcUsMGKrlay/oIxN8/WlvgbHDQYq15PUvWwgCCDg/I4moMHZt9b0LedqE8
	BZ3E3NvbrQ/y8x98L1agDSrmX2Ya7LbShIT/HqIPmFkdIE+DCV+R0XNrh6/GvNoYg1pg6
X-Gm-Gg: AZFdTZfZTW/v6Q9zCt6ObDJlhfVXMpkTH91DgRL90M+pElVo4f0NUx7adiZXdekhYMf
	v0adcW0bSjgP3xqtiY0t1322CTv4JbavfwlQODrKtfFxdemwj8pKTQhHF8jTQWWXQaZQuESwV6J
	5LxSHwu8cK7ypr+uJBk8TjeSCYrr0LfdOMQXsc66h6VH+cIN6xs8SHXMA2IZDNJUjbL2AtCMrT/
	kgP4u2/5y7iizH+baRegWBY0fqZT/GNmYY4G5SakHxf4sfU4ZMWwtE9+m4Trqrgk1yUtHGnaR5r
	Kv18+3Sdyi7BBuFdb8WEGpD7IjUzT6BJWMY2x1q4FYinYSasxK2UwaA9nVnWO03XnG12mHfYVZX
	qrHvu/UBiLptJ29KcrD82CHHPi1qsmvKypmQ9vLtYWK28K2ULmaicmMZRtIyFr7NAAu91sQ==
X-Received: by 2002:a05:620a:730d:20b0:949:5a32:af48 with SMTP id af79cd13be357-94ac94500bdmr230251885a.3.1796827476918;
        Wed, 09 Dec 2026 06:44:36 -0800 (PST)
X-Received: by 2002:a05:620a:730d:20b0:949:5a32:af48 with SMTP id af79cd13be357-94ac94500bdmr230245885a.3.1796827476143;
        Wed, 09 Dec 2026 06:44:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66643cb3sm773621a12.19.2026.12.09.06.44.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:44:35 -0800 (PST)
Message-ID: <edcbefb2-37a6-44da-82ab-ee36052b13cb@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:44:33 +0100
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
Subject: Re: [PATCH v2 1/2] arm64: dts: qcom: sc8180x: add SLIMbus controller
 and BAM DMA nodes
To: robertijtsma@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-sound@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>
References: <20261207-sc8180x-audio-dts-v2-0-76fa3de4de5c@gmail.com>
 <20261207-sc8180x-audio-dts-v2-1-76fa3de4de5c@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-sc8180x-audio-dts-v2-1-76fa3de4de5c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 2SCZ-GPIKMWBkWRu4nwhWH9XvDhJsmGW
X-Proofpoint-ORIG-GUID: 2SCZ-GPIKMWBkWRu4nwhWH9XvDhJsmGW
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b196955 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=gLx3dIOWAj1M_O_JJTwA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX9foNQVleF4pO
 YqRagR7NgwBnEF3N0UjPQtZq1tLIcsDNTEtFe4VoyaeGrnK/q2b6W90JCa1QNbr2GP/xrpX+gyz
 Wdz496KgA9W1QHtnb9t/xe1h0GXxaYY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfXzcGQKEuhO5gE
 QlcuDeiI41tEWgdb7q1/GMtgAF3lN4q/yANVJVIan309byTThUkBXSvt7uxVHboOaDVONgJ9jY6
 9d+JkdyQSuhAoC8B0kWdLLOd0k9SuT2tKgM/Tnsvggw2XLxjr5fIEE8sDubE+ZGH2aVyVkk8f5+
 PJJVrQc3s0Gs0W/85KHzDb0yIFrQLiuEklPRaDhwkc05B9xaueRizJDGGEHVpYH1LvqSMAy6JM6
 YL9IzCwCth8Vh5Rhz9WXpxXWL0Zc9gAihhR2AeAxB9nIAkVHqdKyjD7sshv91sWYwR4BI8xk+y2
 KxdOi9uAqnt92NygWI4JRgsz4FHnl6exU/UNr4Wru0sJP5VmhC5Jy9xceQ+KMT54PcdaDjbqhGa
 V4Fh7UJxsOgsG/9C0HSKBfSkIk3fYkL1o7aBN5iNghIa6agAc4Zncc8In3Wok+uUawoE2SzPdCG
 daV0s95a1qWTFY8gvGw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090055

On 12/7/26 2:18 PM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add the LPASS SLIMbus NGD v2.1.0 controller (slim at 0x171c0000) and its
> companion remotely controlled BAM DMA controller (slimbam at 0x17184000)
> to sc8180x.dtsi, disabled by default for board-level opt-in.
> 
> The 23 BAM channels (0x2a000 MMIO window) and 4 execution environments
> match the SC8180X ADSP bam_sec_config pipe allocation (0x0003ffe7 for
> ADSP EE0 and 0x007c0018 for APSS EE1) and are required in DT because the
> LPASS BAM clock is managed remotely by the ADSP.
> 
> On SC8180X boards such as the Microsoft Surface Pro X, SLIMbus connects
> the WCD934x audio codec (and downstream SoundWire WSA881x speaker
> amplifiers) to the ADSP.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
