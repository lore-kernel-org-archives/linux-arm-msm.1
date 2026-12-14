Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253222;
	b=WVqdu/VuoSg+Lxk9KcwIkJ9zNaLY8SS5eoditzJt2pqoDu8IFxfG9l8MaJXcrZL8VjY7
	 chBvBNXJRwHKaHe49Bb3kwIYxp8kP8MArVq9/wYBOThmHpI3MymmKVSWKa6+F1aPtnoH/
	 aMVl0ah5Xmct46skjG3PI9+gRjiImIIGnMewW3bbf8s50lI74FRImdKri2Exa7HSkq6Dx
	 Ci3Jy5R9iJ4FAWHq1ST5RxBsJwUC0mBNpBXLPOBUDgju3ElMxsWlU13FCITUwl6KZHc98
	 WeyKS4WKCOaiyUfqI5vEqQx/I683HsF0PhJAeDsyW062MHa/CJKTRBiOgpqVBDCVZbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253222;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9fud7WKectelakvgHmg4Y15vqhiVmsABQKHoJu5yc9Q=;
	b=ofblv1nOWybRFR/c+/VjFYJY0lnSKqZEynaVhrubZkSRp9qOOfDPxeaMnSxh63d6if5Y
	 6rlbcvxT0/OF3mPqtWI+vQl1adtuoefI7BWRIxwOoUw+NWwHSwMF9ByIMiasC7yXrodjV
	 vouGeD2GV4xmXfrijZIXLHK4wmWRzk9J/4OOFKMmlEbpNFPuaXi4a1Jz1G8YPXCxh3uNx
	 VgVeAxaybaPYD2T1u1tLBVu0AD8WJybJEpoKG+gAQeYgSnPsLUBgT7Xo6fNO0oNskPV9q
	 tyM5o9z+Rom5SCsNIWU31cbIgstncBL2FZOBMdrMi7FGC/49RHVABcR0bbkwCPPKIGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oLgASlHB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f3x1yBEl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4722D606A32E
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4722D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oLgASlHB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f3x1yBEl
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHXdi3927434
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:00:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=9fud7WKectelakvgHmg4Y15v
	qhiVmsABQKHoJu5yc9Q=; b=oLgASlHBOi7VmUjm/zk6z4Mz7SyXp3ku0eDwrczW
	G57UVTcsEbO9G9bUmPkFSFLEhmfLMb1gzAWsWapZdPsqmqsQeg5MXQxCfLyFVBnn
	wyMqEbpPjHSv5QD76pOjGvZMYiIW3tKLtgkjug0uU+luejb/dUNaBMfO5fOsaQar
	/QyP0vmGd+XEW5dZXVWaUffXSQFuk5lUD3Buy0rkbrw0lJ52KhZc7mK6aUkiph5B
	8l6vvEtdImXkL5mxt5oYKOR2FL3Qzg9hyOknHUFfOCrTKiiD9TPboKY3sNynK3ke
	zlpOe6hkOnrl1lnHhWvjMnz828tyrB7GhZoUYpR17QKJQw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcgjam-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:00:21 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-560292e4c75so6039651cf.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 05:00:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797253220; x=1797858020; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9fud7WKectelakvgHmg4Y15vqhiVmsABQKHoJu5yc9Q=;
        b=f3x1yBElMQUzxWk4A3eEDQdjJLB7u6mUDa+qBlEZ60ZoU0XMEjm1PWGmKz+widRNbo
         NKRk6aGwn4wckGpZ3f9E2i24SFIOWZ3XCqJdPXzPt9TPsOJgDVVbmEiAoA+z5aiXrLvc
         PPyXMCO6KoVL1S7WDzSvrwNu0snAOxo7Z/L/INCD1PUFL1IMeFalfrGj5nW3OYAkYnoB
         NVQ2WQdEszjiyRG5CiW/77rTRQAXmotPp0Dnn058a9gquFR72LxWOLmvvubwwqcRmZAh
         LQLK4Vvz3l7xfv16O1Gmdg6gGJ2xsE/Y2cWk5pGO5lA7FdahEOs8kzHj4z9H+Ex1wVFh
         dHaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253220; x=1797858020;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9fud7WKectelakvgHmg4Y15vqhiVmsABQKHoJu5yc9Q=;
        b=SIainFdyXS9MbVAj2UyYryH4qinwzUOzxz5+ItbSOgbUHQJMSyc3aAy/FoRfHRSmJS
         93urgZLuAFDnE3I21NFiGNSd2J3iTAYXa9Vv+rdZ9ZoK/NQpkBJITPduhNVHvJqJNTNU
         O3aIGO2d+hZYvqlqXT9fa/+51puVdPZeP6iIbt4/rc3BhEPovcqn/7Oamed990rA4Tlh
         dNLircJz1z2CSKlecHanOG/ES7h9sZ6qz37z9ddVdhsAQsdwjSVWiIGVd6p18ewt2xLC
         i9va8eiO2cYqJOJN+eML0hiCyCWLzdJIA2rCmVqAQeU0GZUhvqyHYa2hLAL/knsqDV+I
         oxMA==
X-Forwarded-Encrypted: i=1; AL+hErGD1v+Ej0xBWMrrlHSkNZNWA+oH/GPoduFydfJqUd7RDEcCb7+T75+hlYahlVe48nDiO0EZez2mQ6dSpBkH@vger.kernel.org
X-Gm-Message-State: APuU4Z9i1w8TRTuJpuQ8a46KAYj8Q9/e5wm4F3bPfyve32f0GzyPnC0o
	mksbGhGsVMc+3zZ56T9x7QNgfjpEZnj8rPASVVhwwGftbyVKzbp0XwYjg3IK3+jT2nkWkEtmzw7
	p5qQr6HUCHVF4MNoLjRUguBWkidAu2+P60MzlibDQJ1d9xkTzSze9g/6JHxCIfhRGitKJ
X-Gm-Gg: AZFdTZfAoaope0At73h1d5TN6WtQZdQo+9P/shLmTkOSX/RhganiUGCCxVYMPiDURCU
	dZo3npDIMSUhLCMkq1ORo4bAko0cjKMs6sauuTqRYpS52gcPP4zPITkPhadqehJQEVIgCrWnAFg
	3yPMrbo3jmtw7g7MmUx0CIwNPz8u8yAHkOVGUBoau4+BaXbDpsMMrQq4GpvJYOdQp9/GnNh/E9c
	DEzQbxOQO06RD6cgrCTDYORD1fpU9vrMKrTo+/82UVC459ndJKzwm4A1ZSAJBUAd1/qtmcFtfXY
	rGRDmYVQDmfxrhkbA04KHItfGFmpNHldV9qiUYwMAS1lQL5PlsLlSHq18WJG1KJGyztKdl3ZBCd
	rttfyrQnHkCEd533EUd/ja4L9aohhUEXVcpJLMcVFzrQJfK0aTHuzv/FHxw==
X-Received: by 2002:a05:622a:14cb:b0:536:72b4:b84a with SMTP id d75a77b69052e-55ea9d8b8e8mr131858571cf.42.1797253219741;
        Mon, 14 Dec 2026 05:00:19 -0800 (PST)
X-Received: by 2002:a05:622a:14cb:b0:536:72b4:b84a with SMTP id d75a77b69052e-55ea9d8b8e8mr131857981cf.42.1797253219097;
        Mon, 14 Dec 2026 05:00:19 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27c0cb9dsm257807075e9.2.2026.12.14.05.00.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:00:18 -0800 (PST)
Date: Mon, 14 Dec 2026 15:00:16 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
Cc: dianders@chromium.org, neil.armstrong@linaro.org, jesszhan0024@gmail.com,
        maarten.lankhorst@linux.intel.com, mripard@kernel.org,
        tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
        andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        tingwei.zhang@oss.qualcomm.com
Subject: Re: [PATCH 2/2] arm64: dts: qcom: hamoa-advantech-som-db5830: Enable
 eDP
Message-ID: <jcdexxbiz5ezdto2u4javgewpm7yus7gukyam3wivuic63qga2@pnef23ebte5n>
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
 <20261214-hamoa_come_edp-v1-2-a1e60279ce19@oss.qualcomm.com>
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
In-Reply-To: <20261214-hamoa_come_edp-v1-2-a1e60279ce19@oss.qualcomm.com>
X-Proofpoint-GUID: xLOpsyqGRwuJUXeGCoBy6yoSZwgUQzkf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX8gKlBbzBcBKq
 2i8HQE4p8WIZ9eyacpkyA3Y3YUSh8VVmjxOGcmb0YcsWKhVJoc02qhFLrIFVU7TM8Dif0HPESp0
 rL9g4vc6C05EXYtIunnxuPPVFQOnynC67WOMT9G2zgPA4C0/oy/VEJw+8Aid/vsHhquJtD7Pto2
 rQIT/Omb2/R1JG5ONKhBeFYDt5Hv49TDHm7OzaIlIBF+AFkz0fEhbopPADfIPvQglT6W2P65jhx
 DaYvVzp1QqqW37svwzKZUYE7LjZHHN5Ny+Id2eKv88JUSE0EMmzyn5fK6cFRTJCETop9hwhPDdP
 Mi6M+GpYaZiQKayQWa4oTzDNYSPnhjHg73p7rXPYZcQopC/1zQqiWYBNmrWuBlp7cV0PZi6XMX5
 NEg4RFlsAcJwXrkTJBeudDXNp+U1YSNfpRkZRU69lF4w9mUpuWng3+2j1iLMCs/df2wsMig5Qb9
 jVbjrRyQAdtzLkOEinw==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b1fe865 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=G49hyfSoZsOx8YbeFBUA:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: xLOpsyqGRwuJUXeGCoBy6yoSZwgUQzkf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX6AAOSwl//Sgx
 gKlWsFgnSbIkqtYUWqyEzZlVwg4l1LTdySYevZUlCRM+EduAWY5lGBpQqrMZqV6y+KjyfhcZzU9
 VSX9qUjtCK80lo8ivB1ckZdmz+qMo38=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140051

On 26-12-14 15:17:07, Yuanjie Yang wrote:
> The Advantech SOM-6820 routes eDP0 (EDP0_TX0/TX1 only) to a Chrontel
> CH7513 eDP-to-LVDS bridge, which feeds the LVDS port of the COMe
> connector on the SOM-DB5830 carrier board. The bridge is not described
> as a bridge node, since it is controlled over the AUX channel like an
> eDP panel and is handled by the generic edp-panel driver.
> 
> Enable the eDP0 controller and PHY, describe the panel limited to two
> lanes at up to HBR, and add the supply regulator and the PWM backlight
> used for the LVDS panel.
> 
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
