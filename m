Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527679;
	b=WOnJRzkBEZUiJFOEZG4fyPVH0ngtlbtmYinR+n1UEDbE5FqO+TJf+xUve58bL37kqVXi
	 uqvP7ppsVDYUZ3q8kOSs0D9FdhP2/FcHI6EYOwxrRl92sgY7KR9F/xMy8lvy8+vyjntEU
	 KYcOgzGUXbmf6ZZuWaRRIIJIQakPYaZ/walweZFB5jV8dmvOgPYOt/kQWJsYwsLkWkM0I
	 KsNPgUiQViYzwtLOkQHL07mPjTkkh06h52elbZRm06J1PH9DTED05155quS7wj4KkhZWI
	 7nu/n6YNpRbDniX4dlabDxmZGqySvr0icfpRAFEUTAfzyjMJAwu4PS1OfQTFJpo0eKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527679;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6CIGBI8ZSvnEviWWlsHOR/7wXDxQ2zRMi7V54ctenjw=;
	b=dRIXw2R6lnG2YqNgGynbzCiPE2OVWn4lbm5XxgabBU8A/b43gm4MCCkS43VH9RwTpykS
	 w3q+dcINu3nnVTMe1vzadAvOfk+9cWQ/GHCZpqHXPR3ZQQnjQDDEbIWWfcPCSwNGMoSai
	 NEKWTvnJHRR0g39yeBmDORAYjeGv3tPxGQrzbfTFRrerpkVV/GlMZMnruVVErQsbdDwIw
	 z5K1GbcjdB4zBDpohk6YeIN6S9ad4w5hpJYhWzCLkO99q89DyQVaNB9RdJyfHeSrPYs15
	 rzGKGi8p5CPosMifBUI0PyCaXCCw2y1NB0bLG4ifV3/RAlYuITjZcRl8LWmqwTTMEsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WElacHBw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NX6w5lI5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B8C606A336
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 17:14:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99B8C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WElacHBw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NX6w5lI5
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8ZXH1801384
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 17:14:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=6CIGBI8ZSvnEviWWlsHOR/7w
	XDxQ2zRMi7V54ctenjw=; b=WElacHBw4RWwbi+AV6Zl70t5CBUXJaleg+R4jQ6m
	fBQ4uFFy8cRzhWS31ezQJ2zZY+q7pjFRPth0GVbIs6wI6d1/UEfyWF6pWs0zUFW3
	AQxTEVNiocSzO7pNNXpfsjyaNTs53Lb5UNyafbfdxdBD4a2gih0H269GNBwmsaK6
	ms+Z+O5svg1n2m36Ggtzaq+rPxZ6daCi4dI9agRj8RNVSYdvfaYDfB4hIWBugXZk
	mxslmXe99wlAPUv6bi+K3WFJe+93Z/bEa/w0p6xrqnyeO5T2AWqBpZmucMJiW6b1
	AvwIzR7jJ7HZ9nxJUobHQLeujaKUmC63k04I7khoXg4MWw==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90rg2u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 17:14:37 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9997828d6c2so188757241.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:14:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797527677; x=1798132477; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6CIGBI8ZSvnEviWWlsHOR/7wXDxQ2zRMi7V54ctenjw=;
        b=NX6w5lI5j+O3D/XyOcKMjukRLX2eUtSoKQWujE7uynYZM//ZogSXzsB/WdXNKAMqSj
         3cnZ4zwIFBtfk2Bxk6vSEP3WJSETS0oSQnqnhgYkE4D2KGKjZNdDCtQXGsTR3dIgKv9h
         XS52r9kApsyZJTIEEaM0Sh2jrQot145W8zMhKhfc6zZzDup5JyKzh2GD3HCkcQkpk1hE
         q5E3tKST5o+8Ez3Sa7C3fNGqz6wVBBuqqo697ygpl0O/LZuwggNCQHESAH0YFS3IqTQC
         Ln2663GGLzEAJmJoXJX83XPBMLpYA8J/HGlL/+CK1fIXOcgP20NNbE3zjxHfM2a4JeIX
         mKtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527677; x=1798132477;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6CIGBI8ZSvnEviWWlsHOR/7wXDxQ2zRMi7V54ctenjw=;
        b=Zg4PZHrRq/W+4LgnBPb9v8PpM9sIo5CHOirNEfmB4HDPjaIbKs72EYLZh9pc7B0V2a
         6U+KL0pwyH5Cx0j3lQ9ekqg94D0Zmf7YrKS+3jFOKos4F1Lu95DCEqW7QMjuHU2wscN0
         4y3V6TbkgAchZtWtwjsT0gOqqQ2PfVT57eUuN005+XpBcKCzpPTpJ3Qvek0fXp48gq7x
         wRykV3kP5ywKXMKC9OAPOaZkiWihAag1/oueB255oGdgS+JBu+710dWDR5AOG9XLPhY9
         NuzOHEtyHjxoP7pF2G37attpqU4iI0p8w9bvhIcV8R3S6MU5meXIhHNnvbJxQhFgGcwk
         SjUw==
X-Forwarded-Encrypted: i=1; AL+hErHGUIbuT1SggFj/hPOTmkPuFa/vDiNDft+fnt0Cjhsj66DTH7IJrk/qtXauu2N2jbCTahrTaORqu11VbBt3@vger.kernel.org
X-Gm-Message-State: AB4q+uFJmquSA3nXukb5ZxPk8ociWI6/1pJgzH6IVYG8fp5/uZqJXtvd
	46wN2yezd5zhWsAF+jjmptAg2OFPc5O2Ch/Q/0e1QckUSxU9OJ7iUCs5p20zm7QQQRF/CswOR2Y
	mM+Auz7NMKcZIrCdbJ/5MZhgR5VvZzTMWCWMkw10adVePosMp+NaqZA9gFKkIH4ylGn0Z
X-Gm-Gg: AZFdTZerhbjaYblQHfkzraUpEegLWfZKHIdTPyaGmPilkd6k34Gmn319L6rFwMqWZVI
	NwiMZTBgWc3ZZQfdF8RP6lGEKbDg4IfUMzqzpoYVba2zNvry3gR4dXcnXtoVKhxspSsmb1OKX9T
	ZjtHj+T4iANlc19E/XjfS4dT6zGFHEmPR8ZdgvZU+hZPibV+X2SkFzLvrujpPluQ1pnmQCylL36
	oS8G0gmrY9J68JeKo1kBPoG3c6TMGGKYpk6iGFfsq15niUZF/i6IuDI2N3vwfTBrky8Lb76mnmf
	GzAh2lgDIGnaema/XRYWlDuHp0vLSdnC7Ouc5m3bHxs30l4HcRHIs4laSO9joboyqR97b15L109
	UYYR1iuYbotGTeGe3IcNmRTOIpAH3yJlOmY76RCARp4Wl3ROuKOisr0Of6mHNQnbyl0MqvR8+GO
	613h+Lm2A+TpNqtddxTX78xF89ibSSoMRRv+lL1HwkeztOfNEb8B6sFgurUSIQ4I1wcGxDyKK1
X-Received: by 2002:a05:6102:160f:b0:7cc:26e4:1943 with SMTP id ada2fe7eead31-7dd6c35d5aamr1289663137.28.1797527676538;
        Thu, 17 Dec 2026 09:14:36 -0800 (PST)
X-Received: by 2002:a05:6102:160f:b0:7cc:26e4:1943 with SMTP id ada2fe7eead31-7dd6c35d5aamr1289618137.28.1797527675984;
        Thu, 17 Dec 2026 09:14:35 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040c243sm1890826e87.49.2026.12.17.09.14.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:14:34 -0800 (PST)
Date: Thu, 17 Dec 2026 19:14:32 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sdm845: Describe the SLPI fastrpc
 compute banks
Message-ID: <zt3mw7jbke74tocjzylqgdkvbov5usmdumucll5a4d6p3edm4m@2dvfnuhb6mma>
References: <20261210-sdm845-slpi-v1-0-b6060bab638a@oss.qualcomm.com>
 <20261210-sdm845-slpi-v1-2-b6060bab638a@oss.qualcomm.com>
 <904d5a6e-4426-4046-8062-fef9d50a613e@oss.qualcomm.com>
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
In-Reply-To: <904d5a6e-4426-4046-8062-fef9d50a613e@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: gWkOQec1xjMj16nep6x0_58OofgtqNF2
X-Proofpoint-GUID: gWkOQec1xjMj16nep6x0_58OofgtqNF2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfX4cxMRO+hnbCN
 xLBKwYWeBSFijAHwNgPsewNZS0vxVHLSbV5kcOuuiaOx/jULBRuaLYgNCuZCASb7iwo8KGLAtvn
 KYO+D/c9/sl8s5/aFc94QpDrKCfZhp0/QIMqDG6IfmN7pNrLMFL1eWCTW1OuBmlGF+n5Zb2qNGS
 0ODkdUI76m7O5CUXWiLMGLzhxv/3SHQTOYagsYWGlIBv0Dcuk+OcONUaeL7f1BWF5uFeny5eZJW
 tkEhWmGLVpQ+npr0tLELR5b/06F5ynb580+hFS+efPUtfyrE00vuAN1kmUrXh4r7W8sDnnXcoZ/
 74Q0eL3hTAjr2wqNuyW1x450xR/SuZcWOGTX9mth7lPCcGLZVpPau3ljqLDPXA6N9OhZ4+1sFBQ
 IPah8pBm7FnajpJpekA8EAWq/+RlfmE2KL0chS3XHG+i9SpA+4XcPyhH3/BoBk2pGBmHUkGzTPE
 q/0yJ4tmJG8QXWDmx4A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfX3aDNcApY4vLf
 32syTWP9oSV/D9VymEi7TbBdNSQpXiARTxjkUZ+Y/ktwskhUt6mwEaUoxuRV1MIDJzGdPec+4SG
 qezaCYLF4vHiJuEvJ3xGI78P/gkc6NI=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b24187d cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=sKsJ-oiULDWIsQfQewEA:9 a=CjuIK1q_8ugA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170068

On Thu, Dec 10, 2026 at 03:00:39PM +0100, Konrad Dybcio wrote:
> On 12/10/26 2:21 PM, Dmitry Baryshkov wrote:
> > The SLPI fastrpc node has a single compute bank with session ID 0 and
> > no iommus, so its sessions go out on the SLPI's default stream 0x7a0.
> > That stream is owned by the hypervisor and only reaches memory assigned
> > to SSC_Q6: any buffer outside the fastrpc reserved pool is a fatal SMMU
> > fault that resets the SoC.
> > 
> > The SLPI has compute banks on streams 0x7a1-0x7a3, selected by session
> > IDs 1-3, the same layout as later SoCs. Describe them instead.
> > 
> > This depends on the fastrpc driver placing SDM845 SLPI session buffers
> > in their session ID window.
> > 
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> > Depends on patch 1 ("misc: fastrpc: Place SDM845 SLPI session buffers in
> > their SID window"). Please merge this only after it has landed.
> > ---
> >  arch/arm64/boot/dts/qcom/sdm845.dtsi | 17 +++++++++++++++--
> >  1 file changed, 15 insertions(+), 2 deletions(-)
> > 
> > diff --git a/arch/arm64/boot/dts/qcom/sdm845.dtsi b/arch/arm64/boot/dts/qcom/sdm845.dtsi
> > index 97897dd1ecf8..f08ec998da3f 100644
> > --- a/arch/arm64/boot/dts/qcom/sdm845.dtsi
> > +++ b/arch/arm64/boot/dts/qcom/sdm845.dtsi
> > @@ -3525,9 +3525,22 @@ fastrpc {
> >  					#address-cells = <1>;
> >  					#size-cells = <0>;
> >  
> > -					compute-cb@0 {
> > +					compute-cb@1 {
> >  						compatible = "qcom,fastrpc-compute-cb";
> > -						reg = <0>;
> > +						reg = <1>;
> > +						iommus = <&apps_smmu 0x7a1 0x0>;
> 
> no dma-coherent?

No, SDM845 wasn't dma-coherent.

-- 
With best wishes
Dmitry
