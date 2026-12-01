Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135346;
	b=2FJ40bRc8sYQHWjNI2PDrIE7k78cS1nskowUUVCBrGkpSfsxt3KB8yIt4HXI8KepHNhH
	 gEtdozFRBZKZmhq9x0pSV8+A0AUnPTMiBMoGYZIHAgTC0rGhRbBpAVj4pAGSsxkxJsE0e
	 1Z0/2quGd0/hQ0o3/UtkB30O10YVEYQUPx8GKhOQL5UNIh+68uyfwwOTKI9PX2LaLL6Lq
	 lqqklU+lYQRDmI0fpNAj8mXRvjzffLUdruWwHNPKhO3lFSgzIOAfAp8OqWxfHoQdVyipJ
	 Sq9HdO/Ii4O89A0vSp6mQ0vNXULOJ/LtvBig6MAPBuFuQBk7GtP8GXAszxm1KY4GkJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135346;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QhLwyYqxowFBZ5mCyG6qrv5mL8VNFZWfa0/y+5cZRFk=;
	b=rPl9IFn0FJ25IhX/tNuMWJuosjHIKH/i1guTqIPFOqJegx9k7q387OXcyfxsmyqOpRGI
	 c7wIksmmkptstuUIBkpMlGSfM9gBHpThVQwJGGsJKMObT2du15FCN3lzBkKcsVmoEVuXn
	 Hp4xGWgPHURc6uH5u5G24YmVYRmaLtJ8srF2XFKxiHXwfD//fGF/+7Gav8MWv5yyqLF30
	 lSh8jN5adHv1TOifX+rnQrAvq6/YKw6PCiE86Jnxati7DiMN8IxnD3gK3z85H1uHiRScf
	 nsUiW/Kmi8vMEi65PprOEYPGMmDEO1QJEIfTXxZu799kB0vPO2Xy776uTC5FQZ9TLSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SP8tCqC2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=awBOqOIf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 494F8606A330
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 14:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 494F8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SP8tCqC2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=awBOqOIf
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1dGH007061
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 14:29:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QhLwyYqxowFBZ5mCyG6qrv5mL8VNFZWfa0/y+5cZRFk=; b=SP8tCqC2J6TtRZCy
	K+dxlUNsOtBvLG2IGHUXX9HBwW5LWbF1EEq2o/ByvIX2XxH38Xo85fBWnR3ReBU5
	BuGBgU+sqmHlS2we8fOLY31WNCt2fDFkVbCho5xX737Lf05SN4mqqaOIW6l1lopx
	tq8O9/YzjdMdkYncl6QZXOqM9fbPtuGDoO7Wuv/vvNEv1zuKRxVs2xM+lK0P/wYT
	7FKpduFU7wiNAfAPgCruP5fcgg1rIQpHPbi6e8qvNKB5o9hSbmfxjbqGshFC3TfN
	vhXwAGBnxjDzTDZbaJvXE9DGi+IjUSAuUotq3kSx1vkhQ21xFg88ixvkA3B7vE7O
	nIt62Q==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng1hbs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 14:29:05 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5eab0ea26afso489507e0c.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 06:29:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796135345; x=1796740145; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QhLwyYqxowFBZ5mCyG6qrv5mL8VNFZWfa0/y+5cZRFk=;
        b=awBOqOIfXhXF+UQjJIMbzusNwfuAUSB0clxJKniaya5NWWzOoZVqeXbN9YuQxpPBwn
         UuCPyfYHxxFunk+er4znQUFCWQ2j/puN4TKRLblRs9Iy/w01gLPRMrZ8wqHvgqbZDJa6
         dweCC4245KmmzXFw5U9JxVBeTeO+Z1pHZ8OX7TQ9nB2iq/+ZuoDOkkCILr/kvmMhtxJj
         43/dZ1tb+owMklPUxhr0lU0W+o3Ksodfeg9s3RH4JGVX/Dp5MlrBf68pZyNGyww8xMKu
         GciU7CExVHjYlBunUgScueEAPqH3R1rZeJfiCn7pXVQnviS25SDyJSF2EGylON57e8+J
         jd/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135345; x=1796740145;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QhLwyYqxowFBZ5mCyG6qrv5mL8VNFZWfa0/y+5cZRFk=;
        b=W8tVYdVwbiWqIXeSISPLzJwM10NIkHYreavYqu7kAhW7NxqZg0H3ZpMlV2HFC8AJJY
         RnNeuMMAF6f7cM0MtzU8x8zJHWPEMqj7r2qXgZhjMtiFIkEUoANTaycLttT69vdU6jRb
         lZWWhLpkNHSH/Rd0xsxlbqbfsdov6XN/nl1jmgTYnxN3cId/DtqfTj0piPwxcZUJC7lx
         1YNtrAoetc/skL67XY8wDuEtLy2Jsltj9fm4atAretiZc6vi78V+MU0/rV7zlPCtppTw
         o1ACecEIHyjgkS1npb1eF92oYaXMRHtzHziJumPHdAPnZoQ7O5BQhhP9djPWhb1+fSuE
         Tsew==
X-Forwarded-Encrypted: i=1; AL+hErGcmR6VipTd/8NeOXdPMkqcECthGatLTGWI+ImM9D6KzRKYquJ3b6/7U86JiiJLYJTLJ6goB5UAA5IYfWqA@vger.kernel.org
X-Gm-Message-State: APuU4Z9CqT6ygGouRBecH13O7toBJz/XwQfkXD+wYjNG3+qRzKs1hjtW
	L2x3/AwK06kGG43VJiHRKb0ikBWRL1Tnoi7JUZDPGy3MJT5TTkoKlfBQ75mrTHqNsgIPY3blJJs
	T8DBYSKQ/RpxvtWko5HYrHf37PR2HZNMCwre+bIzKwJkOLdWpNb7PiFLUEkQ/mHZ6PVfB
X-Gm-Gg: AZFdTZfyssnHYG4Na+OqLJ7VMglf3+g/aZhQdDCq6nMO4zQV2P6QIh+l/pma4C2EqJB
	4pylHY8i0vKWiNO2V6FImQeZp5XELbT3D809bQBWyaXiPkaKqAiDGsYvcvN1YrlUFsAkse59Xf0
	OgkgCL32OPvlSPuJNNiA+qdn8XFOVK2croHVsgRFh0VxqX/TFdH3OuKp9WbhWVKlsE04YfsjLBt
	EV4l32GS4pmJBH+7QxvonekvGPRoRaKF0y/f7tMVHcfsMOzW5eFLhfTpcp2g3oK+B3OPZxYwrxb
	44q1XhgLyzAQqHI+MaG4Nv8OxOdsK1UznBYym84tJR0cv8gFKLdOp2XtSpDfa1HDv9+JuZH9zrW
	7hPp16SbQuzG8zDYgOuS6iTcUMMfwlQBnPP/ct6460YANyfiuyHKC8yE9+oH9GjcFarHLkA==
X-Received: by 2002:a05:6122:6107:b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5ee8ae0f76bmr27607279e0c.2.1796135344622;
        Tue, 01 Dec 2026 06:29:04 -0800 (PST)
X-Received: by 2002:a05:6122:6107:b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5ee8ae0f76bmr27607240e0c.2.1796135344103;
        Tue, 01 Dec 2026 06:29:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe25asm1262054166b.11.2026.12.01.06.29.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:29:03 -0800 (PST)
Message-ID: <5e5ce92d-c33f-49fe-b6cc-47f789759bef@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:29:01 +0100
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
Subject: Re: [PATCH 6/6] arm64: dts: qcom: qrb2210-arduino-imola: add DP audio
 playback
To: Riccardo Mereu <r.mereu.kernel@arduino.cc>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Riccardo Mereu <r.mereu@arduino.cc>
References: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
 <20261201131212.161224-7-r.mereu.kernel@arduino.cc>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201131212.161224-7-r.mereu.kernel@arduino.cc>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: U4VCI-G_9J5MhtRR3RNL0ARRlJ6T0cLY
X-Proofpoint-GUID: U4VCI-G_9J5MhtRR3RNL0ARRlJ6T0cLY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NyBTYWx0ZWRfX7X6snxAQ2yCY
 RINVNZKPcbDb0oVr6DmZQs8gbVEsnxLf2+Cf94ANM2r7V2771C8hLBbk4nTO+jD/N9+8vuQoTSQ
 8LOXADIo2yLNHt/+BspJ8KTfITkN7F64RxLep6Ckaq/kciV2AJJi0abg+BmRUFEDEbnTtOP5aW2
 Fjk3A4KFI+QT7++cpOEBDMd9gd7L6dU/wg/wKScxv2xOxg6+UEOpEDLba3a+b8sXrlCRdcjITbX
 SNFQxEs7Vu2ff+moFgxXLS5WIwxPgDzDDB03BWii6Ngxp5mXjlvTnWn6Ub9CU9YRvY2ckvkVeuq
 6PkAbrvx70V1DxSlAnTM3IEZVQZTqT4s3+1rBZlAVfvEbQW4/F9VLPnLBH09KclERzfX5NaHpos
 huz0vovNHnFq1xjJL2W1JSnkHB7Hc6ukLUVolWlsvKKZuw1cFJJuoGCD2mzTjIgm0D1aNyyjxKd
 h5LKPRFAHoojGvESxnw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NyBTYWx0ZWRfX4C/OlwaeXp5l
 BnBoP/PNzEERGPBwTzOL1gvQr5pPRX5i+zRT7ZQAIydZL8oC0pQZXU6rxok70PXty3/N9esN9iI
 sTNucjgMkaqueOlyWOqs7ObxL3R5Qg8=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0ed9b1 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=QRcJuNPln2B67cfwCdsA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010057

On 12/1/26 2:12 PM, Riccardo Mereu wrote:
> From: Riccardo Mereu <r.mereu@arduino.cc>
> 
> The UNO Q drives DisplayPort over its USB-C port through an ANX7625
> bridge. The bridge takes audio on an I2S input wired to the LPASS
> Secondary MI2S interface, data on SD0.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
