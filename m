Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982788;
	b=lfJCU+Kmu5oP70yucIMo8KB2P5rXT41zRVs1msBTTx+jl/GYb8mGk6Ma1FUenUz7xpta
	 KhzEMNy3UYFmwnrBfAefybRrejUqZY4u9wfi0n+NU/BHxmQCqfLvEDmKLeI+c93y6VzsG
	 XuGlw4OWsKqerI9tmQ52XIkdYZ0Em3a4rqWa2FWdxGqkH39FxXj71+4ivENdKllPI/Ktu
	 yIY/bFuMWO1hDguHw36SWAli/1csz7J8356hclXKlkeQ+SWww3QB4DUXEn5coet3SGj9i
	 +XVy6z3HFk8lOe/BqeqanKGDa9UcuyYBgskI/vltGuIyCp4PWfFYnmd5rq4huk37nNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982788;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TMeipt9GuFOSqwvAJnDsjJTZPqObS87Hb9OKK6XoTps=;
	b=DO+6F3wVhkONVqH+Q6NZe9cwhWZ47clUXkp1/w4l5YQsnx4bZtP2xAuhTCn0Np1a1K2H
	 4t6WPeTGGk9E+4LcGb1UCa0EIHISAUwlzhglUFliIqqV6iJEPMzh0j/RuZi/hXmVhbGc6
	 aw/fyp3YJq3QPSiQCctkrTdlButAMnX1zColkF5P79N78C2EYhNmvg2NugHsRpP48k1kO
	 xjfDHl+uOTHZUN5m72KyLeF0gWtMK+HstfkzHzGiVmPNSk9J6Moba0OFTmTH3Wp8AYJuo
	 ULQ+YTN8R1dNMNlyJWRTSM/cA+WwUaH0a6IrQlhbZaEkQTYGsqwiiWgPeszSlWImJuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hmcRmlcR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bIIpXPXq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF715606A682
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF715606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hmcRmlcR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bIIpXPXq
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pGnP3882448
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:53:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TMeipt9GuFOSqwvAJnDsjJTZPqObS87Hb9OKK6XoTps=; b=hmcRmlcRMukPYS8J
	m1Up2z3mYCp0i/7sSCDwUA49LXUykHdlOmO8QCbEWYqRU2XMbAsPbLN9cF71T0aP
	Bjz2cCfIw/mEWMIji6M16OJFqSDfJKbYz56slKExfttpXalv7cH8wflJH6zOKc82
	ldhtLM9XHG1U9I/XgHGBUDMw/Jj42AC6FAor3O60rBAlCY5qw/DuafDgI9nVW8OW
	rlyBBG/i3+JjFRabqaBouOF0vUbk3iDXH40Vvr30xRrvo4CjKjrFF7FewPfgFuoJ
	oMc3hRGoc/vH5HxIV7Uw0frW7qXn5LTSpjdFke+JsQf5+ApxjipMEeKexPH4jj/P
	24/F9w==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv0s87-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:53:06 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53630cded29so2458451cf.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 01:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796982786; x=1797587586; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TMeipt9GuFOSqwvAJnDsjJTZPqObS87Hb9OKK6XoTps=;
        b=bIIpXPXqJgRIDB/YYlMJR5kB7zO4q+4psIGY8n2mwNUry9p7Udevi4J6lnDWMG+4CS
         W7YYU5oHg93AfKaP47wXwKQSHESDujqsFvhlTPgn4w5pRlE9KYCrXKCPmHMOIpyNgkT0
         HqCLwJXskgt9x4hLTKqlRQVbq411irirSj9gEV6/e+UuFYqP/tIwkPxUhJAvRctFo8jk
         IEp0JRBrjERjESs3T3rB2mpv1tTL1B6nh1y2HGJLUPcUOSwgZshSMAtPIOSSfw1hZ/rz
         CBEbg4BgzX/QRlALok4cXhnZvo8sRfsLZeZ8nb7zfkXFKUxZfJhDbtPb6BdcgMUgs4Xv
         MTNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982786; x=1797587586;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TMeipt9GuFOSqwvAJnDsjJTZPqObS87Hb9OKK6XoTps=;
        b=gKX2GyDL1cevKTLyspEBqByqp1MU0j/JTz5y8ULq6Ktk1dsjfMf1bO1ZqajZH1VpxK
         10bzc2WmXo0t0NfVP8n0nRR44FcPasqaSF3X65tyBSyVZfVebEBg/zT2Ph+YdPTH1TR9
         5sWrFdEVLEVF/d3UpNfCQAaKFQ5mreRmHhCCSABMDFlVCJILp1T6VY0QhnW58jdLMHY7
         kisMK12izoL2f4LayJKh685xgmFpkKEE0MtxqkiTzTMGGISdpQvOCBgRe3ZW61XAOGsM
         Ho2nH2ufizzITfhLOXMqBSgjd9H9fuPvqmWoyRC2yHLT5K/FDv5OmUBlFVBcCoKgJ4+n
         cqHQ==
X-Forwarded-Encrypted: i=1; AL+hErG2g95nHFse3TboolybDKJpWpJifPoaJ1h65pkeWF/SJEefyePhnd3Im+/7wyKCk/eGqaw/rvVzN9BUuU5t@vger.kernel.org
X-Gm-Message-State: APuU4Z8/ANlFDCPoAhUjaCNMjvLChdLCzL97jYlAplEk/t5DQF9FtHGs
	umNj/kwcS91Jer9DO6Cfi0bYatfXOAeVvItosvfzW25A2KO21U0zyBhnQpwhb+q7Nid3NNIIVBY
	GwMDIYC5zj8ANtdARd3O2uNvh6RUPPuPkgt5eZigxcxyAjqklHI+nuUKi+dd2lvSGw18N
X-Gm-Gg: AZFdTZdGCpKX0++/JeardVyC+aW2OLIJzzIVKBb8dcYY26iyk1K9j/q2YiuLBYj85N4
	4NIO6qWeB94nqx3dopgVf53e6vAahMtmuOgo4dR7z7aYyJZsp4uW/zAaZIJWAEuNttIf22Y4gsb
	vWnbsKDva38/v9C4BZBRj5vjmVyEx9TNX6EAU8Ci0SvKJ7s05BEiCICcqbLzL62YrAB4fx8s9p2
	93UZbicY6UyWLM6NRs2aPhfkEh8xhB8NhjWna9e/MfFj7XBL3osY2Wy6r3g9kf0OdS7T2uRgHap
	e2JufS9Fm/FxcFmA5g/33NXbr/6KpoG3pA7Vf1gPysyeLovF0uiPakwHow3R4zHoMKYBEvAykoG
	rvopC6DNzR+qb/MGZJJxwQUIVejjiceCoyf1pU1V2VFobIwMbtpFg5TmiIzktyMGDY6ZW9c0=
X-Received: by 2002:a05:622b:105:20b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e9fd250a5mr6275131cf.5.1796982785984;
        Fri, 11 Dec 2026 01:53:05 -0800 (PST)
X-Received: by 2002:a05:622b:105:20b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e9fd250a5mr6274981cf.5.1796982785553;
        Fri, 11 Dec 2026 01:53:05 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0972fa5sm62700766b.33.2026.12.11.01.53.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:53:04 -0800 (PST)
Message-ID: <2b8e0d46-031e-48ef-a9d3-0be13ba0385e@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:53:02 +0100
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
Subject: Re: [PATCH v2 09/10] arm64: dts: qcom: sm8250-lg-timelm: enable USB
 Type-C
To: Abdur Rofik <rofikcoga@gmail.com>, linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, phone-devel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, linux-input@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Torokhov <dmitry.torokhov@gmail.com>,
        Ivon Argel <ivonargel13@gmail.com>
References: <20261118120714.31505-1-rofikcoga@gmail.com>
 <20261118120714.31505-10-rofikcoga@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118120714.31505-10-rofikcoga@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 88rk1He63ey2y4Ta1BLOATrrztvfGeYj
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1bc802 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=pGLkceISAAAA:8 a=q4xH9G2NSYfFoaas9PUA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzOSBTYWx0ZWRfX6KVxVhhI5u2M
 9vCYGw1hNhSvfr46zkgdU38OJpRqr/qdoBD7buQi80RrCDVfHkUKkvn9VJbg/FmjYiV/b8q1uuO
 aS9UZyvmU9+whCpU1iZoZEuMEZNYuOiyOYYcUEUtH+P8rJApIW4DE5AHQXbdz0GKue9WiIaVQ0Y
 rwLV+0SxTzXaKx5982lBpQTSz1HK9JFBTJRgOyW3wlllD30ofW9cWImPy6sfgf0Y5NnlidxaHdB
 b9o5C0wspku3QYwwd/jW87LJuiMXT8qnU4Tqs44FMyPw/Ajf69Mzoou43nwBDEJTucObqLye1V/
 nmpq6YXU4cW7th11tlBmYOBdRZ/9UDR5OzkUnZCfFi9dl2ERnQ/17yCDDu3i6IeeLghOJgNVCCq
 HoTJOVi/uOo85YPbU43EVzRAlgxX1ZBw8EbS6OhflHutSHHOVc+ZESNFg8UNjsWsuvakXTaMLa5
 483cHP47VdL40E618vQ==
X-Proofpoint-ORIG-GUID: 88rk1He63ey2y4Ta1BLOATrrztvfGeYj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzOSBTYWx0ZWRfX70kjOG55vTnu
 cA1/Qxt0A+r1tkn/fV234PiLCxEQKCH/fCfknSo73p/I99ViFcGYlkSO/c1GV3GyLNlivOSgCbB
 RZmNHfuGrqTktys/DZo8+H6k2yxclxs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110039

On 11/18/26 1:07 PM, Abdur Rofik wrote:
> Enable the PM8150B Type-C controller in sink mode with PDO_VAR up to
> 9V/3A, and connect the OF graph endpoints for USB DWC3 and SuperSpeed
> QMP PHY orientation switching.
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts | 48 +++++++++++++++++++
>  1 file changed, 48 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts b/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> index be5b894b677bb..12ca5ea921fff 100644
> --- a/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> +++ b/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> @@ -10,6 +10,7 @@
>  #include <dt-bindings/input/input.h>
>  #include <dt-bindings/phy/phy.h>
>  #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
> +#include <dt-bindings/usb/pd.h>
>  #include "sm8250.dtsi"
>  #include "pm8150.dtsi"
>  #include "pm8150b.dtsi"
> @@ -556,6 +557,45 @@ volume_down_state: volume-down-state {
>  	};
>  };
>  
> +&pm8150b_typec {
> +	status = "okay";
> +
> +	vdd-pdphy-supply = <&vreg_l2a_3p1>;
> +
> +	connector {
> +		compatible = "usb-c-connector";
> +
> +		power-role = "sink";
> +		data-role = "device";

I'dve expected "dual" for both power and data roles

Konrad
