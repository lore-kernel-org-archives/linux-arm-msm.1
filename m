Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038484;
	b=oMwKGSOwLNqFZJ46OfJrYLJoz4zTvuR7rKUUz1yZF/OszBJTP7IO4VxDK0VIsMTUiK7j
	 muNWKuqITaqSQMP4bSW/nYZGzzMsXZAZeeziWAEF7sF4zjxR7bXrZqwSQqEWEVnDklxd1
	 yXFhpsXgElNy4brYspVk9T4jHwbM4EXPcf2T+qg5eY3D6WmPA4H3B/C86DwtW1I+uWQLD
	 eX9cbd973VI5jY/l6kUDRJcjTjaFIyinZ264zh3WaYn10JUmaV4dtJcv+LxrJ2QTijev5
	 1lpcilMmA8uuLCcinTr6DaxMWMkYOGQ+g0Mg0UKod+T+Ef7J1AoD5KzL0Yv3nFaFL1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038484;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BmW9t6NAwuGfiDemEeza4RbC1CJJ6mjEv73qp6cZdqI=;
	b=E+I3VS2jsVf0wzfpssZ0qFTucRdOlkMKTy5Kb5LWGAXBUw2YZ4bhP4j7VON5uLMPgA+D
	 2fFdH3imjWITrlEatIDt49m2GjE3eB6neGs+Wr2ARWK+tEip26ZvtppDHVGOOx9ws4G9c
	 vYplwJvAKMOYRgzVpoyo+Y5ROLVTVJKAHP6WTZHzEWk7VBnSSu4wJKzhXWl7xJ6bkLL5I
	 Sf4QBbQEuK9PWzOWKiqpKhVsT3tSoQq6m+z9NN/YdBPFKufqwGf2NEJSERgZ8fgaxBHc9
	 s5UIUIvmQBf3cWv69YreQR0a05HdK229AyzUhnp4GjKJMcHW3NLix/DBEFNlf2mlJtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hFu4Bfyd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kBILEIxh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69608606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 11:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69608606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hFu4Bfyd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kBILEIxh
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VIwT2004681
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 11:34:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BmW9t6NAwuGfiDemEeza4RbC1CJJ6mjEv73qp6cZdqI=; b=hFu4Bfyd6xOHg/Db
	zxfv7rdhPZeDo0OuJdhGeGg72QwNgsg4LlKNk0G1s4oNxi5pLVMj2Z7gW0CZ8Nbm
	TOEb5YGFp53ItosHgcVgD0fCYi1uJh5rwXNvC2tn14I+V7SAHWhq5pepzeukARWa
	OkJFt+0xwF9eBDyYNn98yMTYAZA0eNwn33N07uGAV9RC6RWTdy5yE12C+tZQCBbf
	yDruSaZ38SD6cbBJV5v3y9jgl2zRDXXb21lyn1H3HYKYyVarv69ePjfSDDYVPBiL
	nb9Fq6I4Jc/H4qZQq0nRkkBKb7YhMe61kHzow5dF/fp37blVNkWkG92R8fggV2uB
	HEX0/A==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477h4eq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 11:34:43 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5ee433ab272so431567e0c.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 03:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796038482; x=1796643282; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BmW9t6NAwuGfiDemEeza4RbC1CJJ6mjEv73qp6cZdqI=;
        b=kBILEIxhJFOYl8n1yFo0+Y0mbEZKiyj4WWdk90gOK6KKEimsJLiL1asEhwlK9Kfwtz
         A9PtPbVpkRfF6rh3Xbqw8n5p3P62boSFc36ReeYBOSmCjxa5hV9wh3Xmu/eG/NoO3CbK
         3g+19sV7WKIrwnclBZnzpFpxF60qmZJ/pcYcaegH1zaXEjkrRDB/ZfdbP7JZft5uNja5
         T/CVGJOMUnNyWCJnkBzk0MCQR2SquUEJsIVkfl8nLXwZOFjlFXma3yV229FbNEyLyc4z
         xf1sea1IaJUye0SkWwe+SmsqLQA3R3Ww2j0y2AgNVrtuSOPm5ZHkd1uXa4ehcNFedtqy
         hJDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038482; x=1796643282;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BmW9t6NAwuGfiDemEeza4RbC1CJJ6mjEv73qp6cZdqI=;
        b=lvoHf14HXmS9wVblypm4wXnEpqtgR6NTODeFtsXEWOSlOvH4hsZfdncTKBfZpksN0h
         ziIEAZqyOLSOf7UqAkfTRnW5qpqsuZ7Y6LsNlizJw57frauHVIjbw/qTDTcDEOJKyDfK
         y39dPFpzUg3BywbLr2NMjhtkCJZLQBqm/ek7HF8vmX92vSFwa628PxL0MBl79gNO21H3
         6pEGF6XmPrPWCtjWA7To2jGhgjpTM0YALD5Hc9v4Zk4xrtjNiWR9TCg0hD4sjDRdu4t6
         U5Ot0zdLKhoaeWkqRo4si45jhDE+eWR3joMc48u8KIVaWwFkCZhEJ/8yTzDyiwma9v+u
         bI2w==
X-Gm-Message-State: APuU4Z/785Wh4DW9faiQBsvPNIgSsASKkNAOFGOadMQm/lTXnjyQQP01
	b3bxhMIVm2qsE1TQvX+fR0iXIZGhJfyJei3shMhgHO0qZXf48D+8rOsHNLnireVM05/OXVDYFLH
	lbdofdnZ+8piJy24MoP1JES3fl1aNdfneMqyJnmrHV3Ms4hTx2Z3b3maFPr68vohKK08Y
X-Gm-Gg: AZFdTZfAVrA98l+zNkTLMD2omol89s2Y5QX003PgvrZr+N4q+336dPLqvpfLYmAttvY
	lRWj4d4RkwD1ILux5tg7mUPNNycPYIh2G1kRlRu052/cxP2BWz8QabLZSE2Q9PzCsOy0StwRvcg
	w7LbbkmLdPV/ExXx9x1CRH3jOH4I9faX+XVjIfe4sDG+zcIWlYB9eVe6j4hB5I9i6r1LHH3ursS
	LDpA6Kr07uDyyVmza+fQHzBH4G7ZQAYLjbFXlRnXsFVCqoiGxwKtAH4yiOPFkb8DVEEbMhBEqq2
	DiCwKrFe6w6e0It2FVYQ0gJ91t8DGYYPU+ZJ9VzMabj6TYa220WckEt7GM3jiV0w/ah/8zvNtWK
	nDFkt5cy7NTWGn/xs/tsUjTN2FHdnidsYxk0opCF6TSrwAQ6t23H7Vafi0mqzw34T/di+w9g=
X-Received: by 2002:a05:6122:464b:20b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5ee8af551bfmr24137154e0c.3.1796038482473;
        Mon, 30 Nov 2026 03:34:42 -0800 (PST)
X-Received: by 2002:a05:6122:464b:20b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5ee8af551bfmr24137145e0c.3.1796038482077;
        Mon, 30 Nov 2026 03:34:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae66053sm1149387466b.19.2026.11.30.03.34.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:34:41 -0800 (PST)
Message-ID: <0dae7ebd-26a5-41d9-ad93-4c6c705e244f@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:34:39 +0100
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
Subject: Re: [PATCH v4 2/3] arm64: dts: qcom: lemans: Add LeMans Draco EVK SoM
 platform
To: Gopikishan Thawre <gopikishan.thawre@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Kishor Buchi <kbuchi@qti.qualcomm.com>
References: <20261123-lemans-draco-final-changes-bringup-v4-0-dbfc15cd0883@oss.qualcomm.com>
 <20261123-lemans-draco-final-changes-bringup-v4-2-dbfc15cd0883@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261123-lemans-draco-final-changes-bringup-v4-2-dbfc15cd0883@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: eGfbIKbImlKAOII43SBHMAwRgz5xLmf-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NSBTYWx0ZWRfX34JdBFnsdqkS
 JJgePd47ixzDjILnZk9qmbfK5lhcwNJY3AsMnrhiDVgtnlobwCEJiBeeoK3eA+jUvVrwr+iSx2j
 pIA8iJwOcAjM+UaS3GDx+HRj5GA7vBg=
X-Proofpoint-GUID: eGfbIKbImlKAOII43SBHMAwRgz5xLmf-
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d5f53 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=euxRR8iBoOeD3wgwRVMA:9 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NSBTYWx0ZWRfX9l4hstuYgYBg
 w037nV4kGlEC6tBqTwa+Oacm3/bA2AsTXBpCVtZRrej5QHbhxe+3o3n1eM8AAw5tCcB3pSmfl8Y
 40G+YG5I3TBehuP0nDBe4beeLZL/GBOmdhr8CsSeXy5kxis7l+IaaHKO64JXyhAyJRLqF5KIXLR
 kW/9so97X+dR7VkqF8gCT8RxcbmHphZmPJmrzakJjmA/fUdSxJ7I1Ji7TdGz+AmZ+IkGzh2g035
 8mo2w2+SuwXskfoXUskMdZv/tSPrJnMgmH1K0AzZOTUH3URvj8Br7omGGRqTKWt7OiXsNwJUSZq
 p1OboV/BBI0BA9MoPzSLUZY9Xb24LRtGUzLjMFBLvdShLf4EeduBqvRVRzr2FVcQrCmNT/xgvDy
 VYdLA8k/vBPBj4ki3Xxgqf1VcQ80InSfI1d8q7+kyiRLuMbznhfkpTf8k4MXMoF1vwAvPMoKrKJ
 WodfVA6SVcq/Litw8yQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300045

On 11/23/26 11:53 AM, Gopikishan Thawre wrote:
> Introduce the device tree for the SA8775P/QCS9100-based LeMans Draco
> EVK SoM. The LeMans Draco SoM is a compact compute module integrating
> the SA8775P SoC, three PMM8654AU PMICs, and essential connectivity,
> designed to mount on carrier boards.
> 
> The initial SoM device tree includes basic support for:

[...]

> +&usb_0_qmpphy {
> +	vdda-phy-supply = <&vreg_l1c>;
> +	vdda-pll-supply = <&vreg_l7a>;
> +
> +	status = "okay";
> +};
> +
> +&usb_1 {
> +	dr_mode = "host";
> +
> +	status = "okay";
> +};
> +
> +&usb_1_hsphy {
> +	vdda-pll-supply = <&vreg_l7a>;
> +	vdda18-supply = <&vreg_l6c>;
> +	vdda33-supply = <&vreg_l9a>;
> +
> +	status = "okay";
> +};
> +
> +&usb_1_qmpphy {
> +	vdda-phy-supply = <&vreg_l1c>;
> +	vdda-pll-supply = <&vreg_l7a>;

Sashiko points out the supplies are swapped

Konrad
