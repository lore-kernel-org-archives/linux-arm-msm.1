Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679756;
	b=NL6jolRy3Up6yLciHSKV68+HEzIekLZFSgF7j4ypmnbZVRPhX7Fpw2zwS4lazAr2YwLA
	 NPy/7DZrykzijuy2Td1ABgGJzeNQsaKjLswgmZVTzCwhvKo4K7ZO7Pu37oBqYo9wgP2LJ
	 QUqfL7uVcXudz76SyFkkCvweKhH0wIearMoKZjMoct7GNWLEiSt4CxMJ72lpv1CJbf2zx
	 +dx94TapeZhUWhzaG8f22YLyAI+DGp4Dxj67tTog9wcwc8gdHr1wkfq0aLed/HBHE1P0x
	 ed9lf4kgHRipuBey1C60PXyphqx3i1HtMXWhCpmYqu/WeeyR8Tkf7WY5dQxrjyhRSvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679756;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gLdRSbqCLXLZobaiiAXIoqdUhPrsvKnqcZnqvULmjmc=;
	b=CyQH2Xe/rWwvR+4FzhwIHW+nwzXXYpUifD1BTfdu7WWn7cAP8+6P+ie9Y344zeNUFXo8
	 ar+mfS04YTG3AxMcLf+aCO610xNFDlSUk+CfEnO+/CWhT8w+ej4K9h+h/wnhlDURAveG9
	 1m9cVXCeJNADcR8jPVN7y3Bb2ti4HGZ1clFIJZhnIjwS3+Ebf5P71TreM9MFdgVwMyaU0
	 VcuCDIN2qEsagO8yxmn7thrGqFI6++d2bXeiqeeb4gU4uOiBdbv55vQ+o5Y9RokHPaymG
	 6BGciCGXb1J7MtM9evq8sZe8e9usj3+1gPUXrUliv+XyCHmCbtw6SOd9WF6lX/NArwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORqJrWsX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G21PAA7p;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61F50606A333
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61F50606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORqJrWsX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G21PAA7p
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u77G3004811
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:29:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gLdRSbqCLXLZobaiiAXIoqdUhPrsvKnqcZnqvULmjmc=; b=ORqJrWsXXMDaMie0
	kSnPOWeVWuEL0k0e8vcEXDuaiXeYdgW+oR0nAZ3gycR9avy/SxOTKJhKtJTPWpYs
	KEGanJ9apD+pYoMFkDu1+WC6VIPUujB56AiM0Z1RSqM/1RyeXYaa78GOM7NTp+ZQ
	0UFlpZyWh86SEasaHqXW7XU/Dmc2Yk/IoOSA1+fGv22UCU2sjMWdTFiz/tTScGKt
	niEoj4UAG51KYu3o+p77uKBE80ECwbWSBP8eU9n2eJOOGQjhlB3xJss4rXIGKZd6
	BFHdULWkf1zsDRNmpaBD5GRZakagXJvH4lN0wc6JRR7cpkjsuv8HGmqDw4IUp5pC
	ZhGhSg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79rk5a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:29:15 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9524467e85bso6468985a.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 03:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679754; x=1798284554; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gLdRSbqCLXLZobaiiAXIoqdUhPrsvKnqcZnqvULmjmc=;
        b=G21PAA7pU+b4PvsfVNyiQofcX4Hj/UJjiVBaPAqQ8KJnMtJ+VrtHE2M77dfOPCHQlR
         sXIZijEeKowUqi24bdIzqWG2A9Mlcb94lfJEH326rnUTg7MDnRdjE5IrpAigye6cZqNr
         GLO7pAbBz9gy8ZqAw7rfsi5ODrMltL1tpaNZXafPWxZxIuEpEUzXbTfm0wclA4xApFgT
         9pCM5P1n1b5m6lVM9uc5Xzf/UxQzfZdYlMLg1UYlN9TB3+rhAmiPH/MoefD34fE5VcRh
         kl/JJWPu6i1569WOIOodmDwlzVgFqOlfNs6viNTTZDBux3YT6yXMNcCZtNWPl7jzW0pM
         J+XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679755; x=1798284555;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gLdRSbqCLXLZobaiiAXIoqdUhPrsvKnqcZnqvULmjmc=;
        b=aHSr22Iz9mBpcRbgZKheqbT0nZdfD+lLReXINdrVc22Qh1enp3bGrbqB0FdLfsu4J8
         nf4JGdG2/Hbco4oudHg7FqnFR3rFh4bdoeASETwTwUtVeZkpU01KwyT4+tNW6bzpwkQp
         86sTJKl+0YGWWObbh0bVwIPakU8eKGVqqL6mvSDl/xWp9nK3h/9xFUu60WfCR1SnY4qO
         nRC/it2YzNZPimrBut0ECqSn7Lu6LoNJ+SOWUPppWf46kVhOEF0twNDq/dOjLYznVvaf
         +UzV1WVQ/dJb0uE+tnWVR0xofM3ckY0F55hXUaDKaD8Xyj0YXysro18fh+0nT5K6QqWg
         fzYg==
X-Gm-Message-State: AB4q+uErSgf3fKsH8Q/8Xh544Lg5Z0fkRF8b3gdhZiD1eHawNmHfJPSa
	QLME9KGEoYQauuqVxuZ07bfTIMAn00tNsskwClsfOnGfbyI92TmFcvdY/XoRxMzjIxQfWEEZMCZ
	VvAsL4gxecccWgcAuG40XXB3U4CdFBP9Rr0gagUtEi2+pecONGowP0D3nrItQCh2SRE3N
X-Gm-Gg: AZFdTZeln4Lp/oZXLbnwvwzvE1YDcL8wkgE55BX8Jbqpk/moyLjrzJIPQaRLsQZ7+3V
	gxlRAgCfhY6E4qNpmQT4ZL0UAZfUDljwAN9qLCGjg8DtRAGfJYmq4dDIwz6aNjeRczFDN/gHPa0
	imdV422WS7IijPFksgBI3pncPPc4N15r4KgAv5/xQGyV2CKd7tTIneu7VN5doFNAehtiRp2a0SK
	YgY7BYkj+vytYJ2Rt+NyydseGpPx/+kg2ATo88NOkQQjo+o3bkVgF0/YX05iVRqUGrB+2s0mYRA
	Urbfy7NULrFym69jS0YlOXSAEcuIgywl8wfVap1K4V5NKmA8crKNxbI0J3S8qmIyBFrD7OQsJvD
	L7deBA/XWlBoa+y4l4RBxs+IAp9UDMsPfLhEM/4qeqf89T8jW8FbxyDd+qlRbj1Eeedg2bEwdnQ
	ATzimT8A==
X-Received: by 2002:a05:620a:8c96:b0:94c:b836:6ba8 with SMTP id af79cd13be357-951da1e170amr245739285a.0.1797679754589;
        Sat, 19 Dec 2026 03:29:14 -0800 (PST)
X-Received: by 2002:a05:620a:8c96:b0:94c:b836:6ba8 with SMTP id af79cd13be357-951da1e170amr245735985a.0.1797679754139;
        Sat, 19 Dec 2026 03:29:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce43f618c5sm357453a12.9.2026.12.19.03.29.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:29:12 -0800 (PST)
Message-ID: <274f4eac-9d34-4694-b15a-2229bf58387d@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:29:09 +0100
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
Subject: Re: [PATCH v6 3/3] arm64: dts: qcom: talos-evk: enable ethernet node
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Yijie Yang
 <yijie.yang@oss.qualcomm.com>,
        Yijie Yang <quic_yijiyang@quicinc.com>
References: <20261218-qcs615_eth-v6-0-540d2af629e1@oss.qualcomm.com>
 <20261218-qcs615_eth-v6-3-540d2af629e1@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-qcs615_eth-v6-3-540d2af629e1@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX7IHUXvyCJwiy
 J67cb++S1V4WgAk4fYLIs8ibPIw0r1gZDwCv0tmY3zWnYe3R/Rh69qIg7ooDGEa5aIDNCDiYBa4
 wONXkCVLDS0I0NBF3F5g0NUs7iFqA9Y=
X-Proofpoint-GUID: C6_lP8vTsLjhLXOhSNH3mWk-IK-s6QeJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX5+iw1kRquXQS
 JCIBcK2qeeCe4Ui5b4D0c9MiLdb7hngyOyfysHg8h2tTBuxnr3up3DC+e34o3ygiSBaZOkRt+TD
 VJZ5TvXUd+87VheYg0inqQHxbI8muYvBr9/sBWrU+Xykxntg47GmF/gyOn8G8Q4AbT45AZVLSqM
 y4xOAAa91kHGdQ9tmpwyopC9aiUP7h1dvd6dCk9E2XOIoj1n4bzyNQR3oh7c7hQsS4WUmMPPY5U
 ves7n8FcgAiD107xxqvihWK28FgjBru0EZfIASaxYzoZBgXTBzkPIT4dmBQg6+q7VGySLkCYUWw
 n+MQWTvCPSdGLXezphHFe4dhKFHJLMycGrZrfa22Zk+o1WO59lUQBTy39pPYexchZUBvyIqze+W
 7cFNW+KuHUGSd3x/XqpkmX06xMXXbJljhHbIh1m7C0+6/Pymcb+FkBP4RlM5iiiSvvITyNLPHyZ
 Rto6DuB71wCjCtUrCBA==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b266a8b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=bVJd_MHG0ZOnrdf6twAA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: C6_lP8vTsLjhLXOhSNH3mWk-IK-s6QeJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190045

On 12/18/26 5:52 PM, Mohd Ayaan Anwar wrote:
> Enable the Ethernet node on the Talos EVK board.
> Configure the RGMII PHY, its reset GPIO, and its interrupt.
> 
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> ---
> Changes since v5:
>  - Move PHY related pinctrl states to the PHY node.
>  - Roughly sort Ethernet pinctrl states by GPIO#.
>  - Use "ethernet-phy-id0022.1620" for the KSZ9031 PHY on this board.
> ---
>  arch/arm64/boot/dts/qcom/talos-evk.dts | 45 ++++++++++++++++++++++++++++++++++
>  1 file changed, 45 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/talos-evk.dts b/arch/arm64/boot/dts/qcom/talos-evk.dts
> index 2ec3710a227a..c95ed55eab6b 100644
> --- a/arch/arm64/boot/dts/qcom/talos-evk.dts
> +++ b/arch/arm64/boot/dts/qcom/talos-evk.dts
> @@ -112,6 +112,35 @@ vreg_v5p0_out: regulator-v5p0-out {
>  	};
>  };
>  
> +&ethernet {
> +	pinctrl-0 = <&ethernet_default>;
> +	pinctrl-names = "default";

Hmm.. my views from patch 2 are challenged :) is there no eth PPS
on this board? Would muxing that pin be wrong in principle?

Konrad
