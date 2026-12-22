Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951207;
	b=pDqZ7JqIVcZZm9qy1awSDAjT9R2o2d7a0xBNKT7aWs4Qb+zGkM9k0F9F1F7oPAYbQqps
	 1UcMNJVt+LF5V7IdCzzXj5+JlTPAsowkscZAQsvGvVml7paGSuSxqtoHGBBVMt33rkMOG
	 SHrufnqlo25inPKToqUjHIOEMeofAzf6xJHdE5OHWntikv6sVgF4WIHG4TjqaO/d32PFQ
	 LLq9nDPN+4FbJ+v2rYzEva2bQp9rmAc72VeRt1roD0xDVetcF6UyWcfly+GOfZLW352kY
	 Uwnlmas6+v/ObLkcyKbnIO70Cp0DGCo/qLuVlxut0D4ex3MjV3TWDaiIRCmssD+oN1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951207;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IJ+TNmiYT8YvAdQWZJXADRu8RsAed/jdJLwfG/HL9iE=;
	b=IIa19Wxni7LfU+oju+H1Nf25yaiSC1SVSeTkF2D9BcNDFlC+L/WiFA07W7zUinCqC9sW
	 8redU7W/ZkIKvdrFlmneQAC51+stEPC6smaaQx4Y5uWL11TRzJ3JxLF13w+RLo8k//kZ7
	 dLfhP6molBuI6S5XsqWaafxYeyOruGAzAH7Frps4gA9s4a5Y+h6n6PESgxXor4O6hD3ux
	 /cBhNGhGSqW21uDuUWvZeeGUSPfVDMhEQ6eDuMRkVOmEdcqrCP+ATa7WPGBDXqjTvhhBc
	 BasfnflQaoho3B8VkvreUwlgrZn6RdFvyu1VqVIap4eq+s+TidLn79JWVFbo308Lw+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A+4JoxN0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dD946kse;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A446606A690
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 14:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A446606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A+4JoxN0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dD946kse
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELRcw2350562
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 14:53:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=IJ+TNmiYT8YvAdQWZJXADRu8
	RsAed/jdJLwfG/HL9iE=; b=A+4JoxN0O9WqPCh5Moupqt6mGRcFchwQXJreyrZW
	9SOo6DMq9vtY7vXyYrAGbylMyN7RrxWExoC1ZDU6b8G9gesUS7i03MJZ7ZNrPZoW
	7meC6CpnVQQAMNWCNzVBDgFDg/b8ukgwTeFYs7LaI0ZHr/AUvKnsUZnNjZMAWJ6H
	JedxHmksdspa41MLTS+/JVKkHscAa0N1WNVk3OcCDY6+js/2C0Y8PbHIly3g6VRd
	4bJliJUyk5yC7JITWNhx95M0/0QcS/BpRWGG3JmDFcN6FJ3bAQqb/5qoQXBg9yen
	klfHIdLUfMCzpTVwT4YVvYQvBn19mMyv7BB98+d7qWjL9Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbtnk747-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 14:53:25 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-952cd9b0194so166630785a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 06:53:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797951204; x=1798556004; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IJ+TNmiYT8YvAdQWZJXADRu8RsAed/jdJLwfG/HL9iE=;
        b=dD946kseTZ4piXTF5xjzjkyLq06/oNNPzljCgcB5arpd1wGjASMnBPEJ3N3gQjNUam
         ZNe4gXrEVvumipQIVCrC1081Cv9KNCizOCcUueovlFn5uGjPZJsr0O9W9iGmJGNBwjaw
         +we3cM+j8DKzPZrsw6dGUwshgWzZE1rRsMCu83hSCNvG3VulgCrQfSnjq95DaEDIcWmF
         lFTjKJ+tVY4JJj1NFGbTNvkusPbKmr6UZ/UmSk0mCw4p8+PJdElV8kq/yeHoF65uD2UG
         Tw9XPvECuHgGzV81EF5cMtagQwGNzkSFzvo20JZZIbfDVJmkt9d/FASA6+DD3CEBMvnw
         z1Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951204; x=1798556004;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IJ+TNmiYT8YvAdQWZJXADRu8RsAed/jdJLwfG/HL9iE=;
        b=pMFVy0Q0xQuF3hzHanocjXpxwoFD/XE2YpHnSASgD3nKlD3EYUnQnmQMu3cbTRfgDc
         U8yLY2Tt5vT0oy2NuSJASorE2t86BBA3EnrIdnzdJgyL4AJG8ce/IXvNjh7CATJQthQW
         dh3/s2CISSBy2zMuxg4piIauQt30qgfvbBHlm71ibZoZi7qk1Dkoo6Zp/I2rSWUV2YiV
         jaue9oP0z+vqE9yjHZsuTbIOJYZ99bV4ZwH0AvlSsb00djJRPgR0KMjmxtH9QVgkn4ur
         wsMp5h/ix0dqn2xXixSjfeLUCYNioRFy/xJ0pQwUY7Bh/IpefmFg6wctoGF73vVhZgem
         junw==
X-Forwarded-Encrypted: i=1; AL+hErFxGUtO6FX7dTY2goKnXOTORiAaXFnfxVRiKoCW8BuIU1IYah1XqTuH2/s+NzUn0UqmfOGPX5MVJ2q6LYsg@vger.kernel.org
X-Gm-Message-State: AB4q+uG72KLXC6wZyxHYYaecuGJAASGh3nuan2MR5bUWt5fcx66de02k
	doo+JkY/yHOBsuXobFv++vUL2lt14v9pvGndNwaa/eJVOEnVlbrPN5zfnkTgppLJwX1nWXMDIzV
	rm0HLcLPOAm0bErvrerZT+pPE/wlRH3/1QP2F5wJH4SymgVGHmnuxGk8pCWgHvOgxOW0d
X-Gm-Gg: AZFdTZdFb+4fofKBoWIF0ITa9lznm0x6tzZ5xVp738O7ZxaGKToAgliJSaCXuxVz8Vq
	rP+mwE8DzAWAKgpcS0b8DmStDwxP2bUTJz18A4nv8bxIPvRHgFAyDjNR8RpXQGHLU2uccdYil57
	FWZgIV9Yg0sJpHBFkVN/uFE4HBGtU+5Pzo8zZxMxIcu8S5Ooa0l2nJv4G+6jhY95XCztlWEE39B
	Tym9R7pGgmAcberI4+Q1syrGYBrI3POFFwfMwa+H5/HCyhqS6j3YHuY5bf2H2kfYL7a0d7duEcJ
	IxIgEnDXc8+1dQCfxrGZ1wt8Xnmu0EyZsW8nKAgT94Ty8QXUF6Zdo3XVQ9RjaWuKVQA0SqytKRd
	2RaK8yBckgT8n+ffojql6qTwbEf8yUdvfhDkatERqBDH1i6LB76hJwrJqZtFmyJVmI3b+Mny/b6
	t/ZPsTsY62rQQD0AfiCfMjnMbOT/vhuXIEz/7860w70jLG5pyZl2Hi26aXEStXFlQQ3quZeSVu
X-Received: by 2002:a05:620a:4506:b0:952:a916:a06f with SMTP id af79cd13be357-9562c00417amr396873185a.22.1797951204326;
        Tue, 22 Dec 2026 06:53:24 -0800 (PST)
X-Received: by 2002:a05:620a:4506:b0:952:a916:a06f with SMTP id af79cd13be357-9562c00417amr396867385a.22.1797951203846;
        Tue, 22 Dec 2026 06:53:23 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c591da08d2sm1241272e87.19.2026.12.22.06.53.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:53:22 -0800 (PST)
Date: Tue, 22 Dec 2026 16:53:20 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 6/8] arm64: dts: qcom: sm7225-fairphone-fp4: Add
 Pixelworks PX8618 bridge
Message-ID: <q7y4qzjnmtl5eopwskgzhrlwfvumr2igw3pmcyi3s247eu5qt5@6zwix2rxd5lx>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-6-5b8052d07339@fairphone.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222-px8618-v2-6-5b8052d07339@fairphone.com>
X-Proofpoint-ORIG-GUID: 7ThB0HQzdYAFjBlkHQZZvwyUFeiK-E6v
X-Authority-Analysis: v=2.4 cv=UNxIjyfy c=1 sm=1 tr=0 ts=6b2a8ee5 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=6H0WHjuAAAAA:8
 a=EUspDBNiAAAA:8 a=09Yf6ZCghIuzbm9d4P8A:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfXyT484/A7aMyj
 7inal/KOiqouHvH6aoq2JatoTKbDMPeeSmlsN+znfWdhQlgv4/74i3TcjMzAG4hY3giGW7am3GB
 WUZQ2e3VhDg93D+ZYTpz6ZZmykb/8Hc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfX4KlMWWDGaEAo
 XBVk7MLiGKq022AXsI17fRszk+H16YgxPKM7UQd6OZFv4VPsnnCUJXQNYbZxMLXyhghW0p+9KbQ
 ZyUy4/zttKL0wATgBM4EnxwErNmpasCWs8vJQqzyDS4dRppuQtUqG058/wPTsswJYjHF7GWaa+I
 Dabgn+O4mZVQ7dalaTPFxGl7rST2SwTJheHF5No1G+zxVssIi66XBC1sNxvry/SBE754oSglETD
 tve4WIy3QvcfjjHp0zIuFZpj9e1w62YD0ywHxYbWD4MYQJ9/ewrxxptuDaIQcY0//aeW1/Fn7tt
 e/qQBSTgKQh4JVmGWvk6znF79GP9G8G9/IjMP0hxOokgDgO0ZNy7gNoUyKcOhB2K9H5EfRBdOvi
 9XZx9f2ABtDrDkQEH365uQazlOv7rXFKT2wM4TGCe8HjpaLLDN9TUig7hqmelgdr8DeHyZYaahS
 zlL1jKfG9cygRbPGaew==
X-Proofpoint-GUID: 7ThB0HQzdYAFjBlkHQZZvwyUFeiK-E6v
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 bulkscore=0 spamscore=0 malwarescore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220043

On Tue, Dec 22, 2026 at 03:32:21PM +0100, Luca Weiss wrote:
> Add the required regulator-fixed node, enable the PMK8350 clkdiv clock
> and hook up the Pixelworks PX8618 bridge, which sits between the SoC
> and the display panel.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts | 104 +++++++++++++++++++++-
>  1 file changed, 101 insertions(+), 3 deletions(-)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
