Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325904;
	b=vOqX65iuKA9d2fsaJIgTpZ+ixnGKPMTh4LuS8SeRMj9UvEr/vZ6woWp6YUnGSm0ybV+b
	 u/5n1+3TdiTKF7vwBSdldTSEl7BWChGg5NDvzbucj1d42IG+wkeHXLGY1osSOG1TNAV3U
	 h8gt8GF5sY8utaAtl+FlxjCtIksA3IQeuhBQWZKHDx07J/EjJNfxMjVTEOGgOgkS5Q7TZ
	 wk5iwUxPWEtHh4l4fB1F4Hlg+biGtgi0OOh4b+9umQmzK1poE1udRRKSLjH6ekXwyF8if
	 EoV7FvvFKcVpGg3YcmhADqwAGUy0wltGCh3QPgCdlePe07xTntLS+NEcQLRNZz9PjZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325904;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sZbC/pw9ovc4Xs73NFAUqwoPrs2strMPLTyHj3Tcthc=;
	b=kzqLYZpC2iTgbj5cybpaSQpWsgvR84CGR5PC+JyH4GOqbtZXPn1DpswQ0I8IdSRojt3C
	 2rDInOmO7fzbP61rMoj82RB9WSAaVZhJRGOhD+/3AVm5TfjkHBmPc41c0HMpWD9Rsez/P
	 CTsd2wSWQlvPd9igYPYwlfaxhjcgQGEve0CqFSkLOW6PkG0i54Lgq9RdPoP3UC2OeEkhP
	 B9CALOtxYBioyRP0LApscETYgMyZiFAy83Q1Oedwg3LSJG/omGWvdxzH2vTMAzcljjzTJ
	 ExAp9IabDchK1mzmyUr4yZkNxoiCgfmkENiz+3/JEvsJ6pvOBdiOjp3BoKc891vvd3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pK0mlYSO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eb4beonH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED83606A324
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:11:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ED83606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pK0mlYSO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eb4beonH
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF5XtZO4029511
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:11:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sZbC/pw9ovc4Xs73NFAUqwoPrs2strMPLTyHj3Tcthc=; b=pK0mlYSOAPOwljh+
	PxHgtJGQ3SdmYG1H7g66ISAo7DznufKWlk4ulhPs8dkdLviK/CdspmB4sMOpS5hk
	EbNUSuFGMWcctUziABfyj2LLSOq+IenbcFsZzqHg6CwmO7glKKvOTv/hglNDj0M0
	aQLcdlB3M4XYXQPt/vUaBtO/pQPzEqTQ98FBxxtFHwIlLJmU8j+jEi9Zn6UOZzN7
	fovjPlItUUgCdUMQmBE7JAJ+ODlTjAknIARMKr0FpOE/KDvN84HnAHZ4iDEJQAHX
	N2+todaVTuGWipP+Y0PV+vdTyahT8hyw+/wgOzflSVPbFc4mbxn1S9+vtMdJyBoN
	gUJ19g==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh08u78-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:11:43 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55f5dd405cbso1308301cf.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 01:11:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797325902; x=1797930702; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sZbC/pw9ovc4Xs73NFAUqwoPrs2strMPLTyHj3Tcthc=;
        b=eb4beonH8rrMwEHd66oDr0t6vbZkHGNR8hmqxdqSWpG/C8pcABUa04rn6d2HE1jVd5
         bM/bR7Ly56Og+vHfrE2OrgHeykvIF0xQ7WugkoFaMuB1dK+gNIl2hdnFZP0vsvfuG75d
         cBA1cQWhVIoaSmKNON3ow5+iuoQGO+wBkyCpXIC/S/q0irpPkvc+52RvWHsmf+egXM4j
         XqL0qIZXjRL5WSbZH0EkjfX/NTU4rjdp0y84qkWyqGRHl1Uap1CGNexcov7vEPDlv+iw
         4LQFT3uqnZXZu7XAvPjjZpcDG/ykawlsR77tqhjqohnZdZa3Tb1AiSjfr2ciIyy3VhNF
         FpPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325902; x=1797930702;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sZbC/pw9ovc4Xs73NFAUqwoPrs2strMPLTyHj3Tcthc=;
        b=oqk5FZrglvI5qQxFd8eAsaSx2bw+45JeFXOgFOzWkCzeBC5ijvFeTVQM0BzJOr/Cml
         m+J6hVh6lnrx3iaEFcic68UEeWqn/OAtimGZfbN2ZLvNv2BnGAgRrZVaqDIGFXnYMGS4
         wh/XYVOEI+FCQMpLipV6uKSES6H5MhDuJRB6nDoo/5eKm32+8onnKdgxXSVY4U8doTjc
         Tp572FIBg14lWALQGruM4drutyXLtW8mYBr6/fLEiM2r03QldrnK7xIABNX8A9KWAUjP
         DrHNcRltwCBFqTJCG7T/T96IgJqUQAWu0MZRfQXMGGDOIyaa+LmULdpB75V+BkZtUOPD
         0pJw==
X-Forwarded-Encrypted: i=1; AL+hErFTdqj9ZP20CMDFlEJa9wVHx/dEWHeRtP07zp7UPSPn/6AR2J8nr996r8Evx2AxmApV/bbZLcMzJCjwZdoy@vger.kernel.org
X-Gm-Message-State: APuU4Z/WGSPEFIKta/nxgIk6H4nSz+KKCwKfgt0/XI2GZlX6lZpHaUvh
	68b2pFjdkWfiZqVb8aa+M/CR3WKH+NLbefHS3M/BsJOaV9lZGJRtFiPBeuhTpkzxTwZMowqgsm+
	64j/6EVDDRb0suUJ4pcsgsEZdV1dcaQHnIgAVHL6PkP3F/t1sYFMqxlpcGHRM6Y5heokz
X-Gm-Gg: AZFdTZcNe1i9pciZOL7pexHKzTcs7mXGOMlGA2BHIsNt7vJSV6OLM2VBll3aR2LD33B
	PYLPKyYM13iSWu5OyqZzuqR100FE5TInH0Il50ghp7BX0XWpVhd+Ai5ps4eSGuUjJxrB5K0CYoN
	QI/EChDZvoctOLhn2AMMEV8lOcgDWOo5zWbgSEcgjPvDsdwV4Upr5a+GYiaDRypxuWsi6LwAIAg
	TdJOmvtlZLiDA1Tn0CfnODAUQdIvif6jtgtpIWrZjXbpm6G+70Tun7sfrQE+BrcRrJ/0dLzdUFj
	LETa2o8tyPYh7Qhn/ZvQHXXqFJjMN+bEX1oly6ljl4RQC8qBrpKLk6QDBvs2Fj/zgxaINGiJbV+
	6YGMsegxGN9rv2DLFCFjx3aX+74ZjV1MadA7nPnUJL1FPFGwdbkmTL/wSwUwJqU95hLULaCM=
X-Received: by 2002:ac8:44da:0:b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-560301b6f5bmr25450341cf.2.1797325902159;
        Tue, 15 Dec 2026 01:11:42 -0800 (PST)
X-Received: by 2002:ac8:44da:0:b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-560301b6f5bmr25450041cf.2.1797325901534;
        Tue, 15 Dec 2026 01:11:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8005cb5d7sm493871a12.0.2026.12.15.01.11.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:11:40 -0800 (PST)
Message-ID: <95e5ed9f-e28f-4621-8dd2-375342e67616@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:11:37 +0100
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
Subject: Re: [PATCH v8 6/6] arm64: dts: qcom: add LG V60 ThinQ 5G (timelm)
 support
To: Abdur Rofik <rofikcoga@gmail.com>, linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org,
        dri-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
        Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
References: <20261215042726.73674-1-rofikcoga@gmail.com>
 <20261215042726.73674-7-rofikcoga@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215042726.73674-7-rofikcoga@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfXwWHQTT8Qspvp
 qYTBSEmWiiyCDKGO3n6M6H+C/USQaEfAgSY9NUlqeZnlC0W5RCwi3O13fhDXV4ydl5VF1Np9noJ
 JYv3bYyEEeMeulmi7ThKZz5FUgchfapnroyxf37a9+Ai9YHHQBga4ST3Aj9gl8lYJCty3swwL4T
 AAn7BC71kB20Gwp2i46RknFoE0GkG+zbqB0VniIvyvITJz6aHY/Dp01Op1dC0hYh/GmluSt1Nmq
 7mGd/jN1bR45LqtZ+pGNkdD/Fv3FwPaJMt9IRqc5L/0eykle8hBhkbO/0tHUKvxblDOEDLpY6E8
 IGms/fmyYvdlVDJNrtiwfv5pPQMaYKSH7IeVKBSo27Jr5jn2m8mdAOC7AK7UmpICcBBccfz6FHl
 yXojR4OTkQVJGhAJuI0UDYs5lvmeGwnOnDaD9TFGQeagaDSiUpRY5NwwoEVj2PI7e7iTL14Basu
 SnE7TZ6xmj9tHto4I2w==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b21044f cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=eIDo9fWw65TlsUhpDnQA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX1mpGaGz1zEy6
 +OxwnDI/weSJcvcSx5MbOhgkyJmgCszBGzHpKlpgyMlZY/UHziBNHDAIROe0HVr+JFChPVluKMt
 9EkYl05uBRv37dVcAdWlTSC9UjhMGRk=
X-Proofpoint-ORIG-GUID: o-7oDhjqaFNkGym4begOg7w2ghqNHXEr
X-Proofpoint-GUID: o-7oDhjqaFNkGym4begOg7w2ghqNHXEr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150036

On 12/15/26 5:27 AM, Abdur Rofik wrote:
> Add device tree for the LG V60 ThinQ 5G (timelm), an SM8250-based
> smartphone released in 2020.

[...]


> +		framebuffer@9c000000 {
> +			compatible = "simple-framebuffer";
> +			reg = <0x0 0x9c000000 0x0 (1080 * 2460 * 4)>;

Use memory-region instead of 'reg' (you'll need to drop the unit
address too)

[...]


> +	gpio-keys {
> +		compatible = "gpio-keys";
> +
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&volume_down_state>, <&assist_state>;

property-n
property-names

in this order, please, file-wide

[...]


> +&cdsp {
> +	firmware-name = "qcom/sm8250/LG/timelm/cdsp.mbn";
> +	status = "okay";
> +};

Please keep a \n before 'status' uniformly across the whole file

[...]



> +&pon_resin {
> +	status = "okay";
> +	linux,code = <KEY_VOLUMEUP>;
> +};

And please keep 'status' as the last property

[...]


> +&tlmm {
> +	gpio-reserved-ranges = <40 4>, <52 4>;

Do we know what they are connected to? Usually that' FP
scanner and/or NFC eSE over SPI.


> +
> +	bt_en_state: bt-enable-state {
> +		pins = "gpio21";

Please sort the pin state nodes by pin index

https://docs.kernel.org/devicetree/bindings/dts-coding-style.html

[...]

> +&usb_1_dwc3 {
> +	dr_mode = "otg";

This is the default, you can drop it

> +	usb-role-switch;

This should be the in sm8250.dtsi

Konrad
