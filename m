Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647802;
	b=auERSr5FSBnyWfVnSEYG3NMGmfczlUd4ooEBcnM/qMexCs3A1bO+LXucT6Bl8O341RbT
	 2G2PThrHzor+aREGgdxtP1nryoh+z0wlgSwSvfDzYVgn0cnFE8Sl6i51U67aC2eBRSXG/
	 KdtSPmfX8Nkm8dVh8rkrWBlTfJzkKMF855JAYalONcoKHpJACtelMxbZOPOkubcpCkjp0
	 sVr7TTUf/CZvHSFpFTvRWADfJJuNchtKhtUcnAy14RgHyLsqzDBujd7rYrQevXeLa6reT
	 NF6eb/3ZXvB0VPBJ8eQe4u6kvGyrYp9LNujr65KihrykXeBZP4OEcGWUbS1n5ne/CCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647802;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ReepMKAvnU8yZu22bIWYJQrULUeWr1poPvEZ0Tz0ECY=;
	b=Xr9y4B47sVGS8AFHfh2NAO+WrFyk3ITjgcHTOhjlAYlrMIqiNFDCYbvtZmKrNEToYTIk
	 JLJ9EvRAIaUF4PnLvwlJa2wwXTqyLHMlftpueDb/Xl6eVbEzKg73Pxig8fdvOb+P2VGIn
	 CioOCVdAIw4Ib+OmXhPN/nOfB79+jPXD1WylA0UpSC8p3N18VC56+sRG7PsZKgafqyqTh
	 Zor+BwYv5IGVVDmVpFYeYM7VVE5g1xRdRMvAG+mHVI9IgaZ7sNF5q3hXjq3+qlZwrOyrT
	 41GiY+hBy0/BeJnHoVYopR6lxmf3cy22ZGXyn5aVnKQi7IWbOZZ9yoaVMBX5SZLFDkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IgPtDot6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kPdTWcwM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D709606A322
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 12:50:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D709606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IgPtDot6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kPdTWcwM
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQBHr1408789
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 12:50:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ReepMKAvnU8yZu22bIWYJQrULUeWr1poPvEZ0Tz0ECY=; b=IgPtDot6gvWQLPHp
	VcgUTo2KfcEkm3QJFSkZBTZiu6WMfSwjjUSbqL7TRLTpgnKj3zPD9S4wFJ1W4UlE
	zARNT0At6vmNceQteLXsB/kZGxcHGA3VoVoAZSS11uayvO1isbQyJXqopVxD70tE
	IDxwsKSJ6Wx8IgUPQxqRXFOBfae0JqHt/v6UEW4XAlBBx4qlDtjomSKskYbz93OO
	UPC1ANKx0EKyRDnJnNbOBgvHjsz3Yp43gunVZYnfVWaUFuCEF2lez3rJx1CQb5aH
	i3jPW7asZp9x2j6IFDaZyokC1qU6HUjnFhZ4oT7A1iBbn2QUBcFG1hQLngK0wM4y
	VETHzQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvykwn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 12:50:01 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55b9c41fc3cso6377031cf.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 04:50:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796647800; x=1797252600; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ReepMKAvnU8yZu22bIWYJQrULUeWr1poPvEZ0Tz0ECY=;
        b=kPdTWcwMjPiLHwmWHCOYxf1JeWxCGxaKXUizhLKtz5UHK9Y5eq2kuMCm18Hf85HdEW
         Sc7wrhzCgkzp6imT+3D2PVy6mA+HSZ6YfedIuACFLU1Z7fqrbCaMmY0CdINS/t3TxBIJ
         ll5EBxFz3n5z7cuaDk7Tu71MG+T23LGwXFlDhdyvF5uZBZFHDKWu0OHqO1IvIga6dnYM
         AL/RecGaaF6g5CkztN/O0lgGvrZBrwW8kkydpuwp3UOokoPHg5ijxTw5fWCZsEjQoN1/
         kJp4AYggvP3HpaB4kq1ASagHyXZ7qJdhQMPxvxJ7SNQ4I5lOVFY9t/Tti6q9ovwpZ41t
         3/0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647800; x=1797252600;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ReepMKAvnU8yZu22bIWYJQrULUeWr1poPvEZ0Tz0ECY=;
        b=yAjMJR8gxbk2KD9CguCSVPWaLIyYSBeuc55TGT+D9fjd5ZA1lFjuBSLfxX581/55y8
         PI0CIuLnpMi7c/PcEuQBsITGC7uq3svt1UxyzRmWNbuBEQj6hS4o9n+qFKxw5eAKlk77
         AypKEkuUbzPFvMTWwVofG8CzFDMQ55lHD38cqTPcGA0WHuRkSdlODbrhPMQzhBIGIDNp
         S4JNM/mr5WeCRj0tRb36S4IYu7YCLYoKz/WIJULwZWOi7ebhSJXLSPtCAaXnVqEsT6KQ
         Loyrws3VK+1h3OCpBP81ySx4nboXL9BA/VH7iqaFAbSsADMTXQm/xhXBxl484SiUw0Fw
         Vg3Q==
X-Forwarded-Encrypted: i=1; AL+hErG2oCfsOd2xHH7NbbjWZhVFJZGNR37kZHJRGrB0dFcwpbIC65xhHwd7UM4dMNO13eAsCqiNafDelx9Nr4xx@vger.kernel.org
X-Gm-Message-State: APuU4Z/XLAnxXRZY5A8fB411vdsUF4lcR1UGfsGA+e0Cl4b+GXy31CRn
	7v+hUgPqYoVauO/k+2AWXXjfM3zPlkhQFAUYbQbuWVG/Z8whiYnoYB7XV1Q/4pUJ4JYphgdwJT5
	GU9v5RAKQnloaVwrfaYOlonBTOXYLjj1nKmJx+cvce/e2DjqHuNjyB+d3eIbk6EUkAtsP
X-Gm-Gg: AZFdTZemzz+B61qOBz+gqmL7XzI54KniSq0+MaiFDZMSj8pjBgaDVb0CCQWoi4YjBTb
	S2ABuxqv3Tkkeko2GJ9Um2iMvr35dH2X+Zmpj6GnZ1wmYDEx00diO++i5GRN0omt9jrJ6KCQ0lO
	iwJwaciwejxzVsBZYe2socQA1LnxSPA54Ji3ent8uNL9AgMw5qj6ht7jIuIaohrYMabsZVNWHWx
	lKHMdsLyQV3kMp5oud4Hevs/QLQc8gxHL6A+0291DSnAFUpycf6izBzFfrohJpXlchcEfQM+eq7
	0e2ngMi+6IS5EE26f9ug/meNkiEvZ0JbdTTZ8WZUeq8+g8m72THJLx4eSCL+6zCk5jZ7ecb/RNp
	VWkQllj51Uz3hEETnmtyGCDcwpUdJ3gYWFIiLIL49M79zxMZSi0JJ3YQTKBw2rWMhYKDjXA==
X-Received: by 2002:a05:622a:a6db:b0:55b:aadd:32bd with SMTP id d75a77b69052e-55e4601ae43mr137501281cf.2.1796647800429;
        Mon, 07 Dec 2026 04:50:00 -0800 (PST)
X-Received: by 2002:a05:622a:a6db:b0:55b:aadd:32bd with SMTP id d75a77b69052e-55e4601ae43mr137500571cf.2.1796647799904;
        Mon, 07 Dec 2026 04:49:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b380adasm421372466b.15.2026.12.07.04.49.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:49:59 -0800 (PST)
Message-ID: <4f5f5a29-31d1-487d-b5a7-b91e4a6e3402@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:49:54 +0100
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
Subject: Re: [PATCH v28 09/10] arm64: dts: qcom: Add psci reboot-modes for
 monaco boards
To: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Arnd Bergmann <arnd@arndb.de>, Bjorn Andersson <andersson@kernel.org>,
        Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Souvik Chakravarty <Souvik.Chakravarty@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Mark Rutland <mark.rutland@arm.com>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        John Stultz
 <john.stultz@linaro.org>,
        Moritz Fischer <moritz.fischer@ettus.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Christian Loehle <christian.loehle@arm.com>,
        Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Pavan Kondeti
 <pavan.kondeti@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Sudeep Holla
 <sudeep.holla@kernel.org>, Andy Yan <andyshrk@163.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Andre Draszik <andre.draszik@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261127-arm-psci-system_reset2-vendor-reboots-v28-0-da05a33b08d8@oss.qualcomm.com>
 <20261127-arm-psci-system_reset2-vendor-reboots-v28-9-da05a33b08d8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-arm-psci-system_reset2-vendor-reboots-v28-9-da05a33b08d8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: h_VRKonVcRCj7LgAfROLCJEKZD7-RQ9G
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX7LWuX/Y5hu64
 woLXXBy3pnieWAbeA1SkZt5gdpSgeagQr/jfqvrk2jQDVddXZzOMwwnLGGJgrvcAbjpigsOCKsS
 1gQNV+1J7de1KbruUw2cFdTY/HAquJJmx0td8yUie8xls7uslynxNlfz7HwG1XxcqQOSWNrNnMw
 nAqvqJt4T5muItPFSLOCZ8UWpP2v3vJ+VgIvsYrmVeCc/BwVX1clc3JiPNmPRSQXwRhadKDCaSr
 998tfSmbddEMaGRXXsZ7Vt7v7tbsjbiWueZp0J/Fc/Dt/NWQbc5bjNfa0GRcBwbDgHmBh4tedeX
 otkL4yl/21IxjXWzB//nAyB5A8cF6Iu66wEKwlTcobGFf9Xd0mSo+29e3aC7MyrC1mfqFNGQShf
 zjUy9TW5mBXHMCOp6MSB0BXZDDFNYFboVptoNUduovSj+q6zuLhdrNKVpBQ2JULcFauib1BIy6n
 Kbj2wB5KbSuVV7ZCluw==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b16ab79 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=4wuITOyn1pdjjq_Hru4A:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: h_VRKonVcRCj7LgAfROLCJEKZD7-RQ9G
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX0hBvMA0IqJK4
 vQfoOUpO5jO3BMnKcknz44QLAvjv4Ub6VlXPxfQVy7Bc1y34e607wB+tQFwcnXqfU4HBMbpVxKx
 ZhmXG0gXYGNr/TSdnIF9VLDZAHa/cJc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070040

On 11/27/26 3:27 PM, Shivendra Pratap wrote:
> Add PSCI SYSTEM_RESET2 reboot-modes for monaco-evk and
> qcs8300-ride for use by the psci-reboot-mode driver.
> 
> The following modes are defined:
> - bootloader: reboot into fastboot mode for fastboot flashing.
> - edl: reboot into emergency download mode for image loading via
>   the Firehose protocol.
> 
> Support for these modes is firmware dependent.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
