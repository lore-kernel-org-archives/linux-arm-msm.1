Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720534;
	b=CrAtOheHmzHQVM7x8lBR1Em9kSRRjqSXZcfIP6F/PLSYKNVTBIeSANQVJrZ4/iuG2exj
	 kvJXooAIXW+MRKWWBsOrP6+zkraDbd51Rhh5Qt9doE5CrmcKRPoqiW6CQllkwbEXb8Jfj
	 adGiQSgIldCmL7K2cLwUucVqDOwxeeQwa8KdsJTrtlCHbw99KKib4DwVCYsPl+tIDIAuO
	 wKNUUkAj+tMRX1U5b3LJKR7nZ4zDOCL98EoXQvMLDtKjLXQt2dIR6XN6HpqEfZLzBEHF5
	 mREG8m5ylwR0gY9mlgopTxNtqbFcMNp1wPx1Xwh5IW3G6VoE5PA7qrhYviW8SSdyFOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720534;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JOo7zRCSAUuZ5e9L9ELIVBpGj1Fv7MYHnW/LXiHey34=;
	b=5njm5vP2jdiRvNKAZ+6f6tpNDt9TZWoxp+RePzy2NC7L3oYXC+liS+EIrleSUr7yKZXy
	 u8Mz+ir0k/jgSKmpxlfzxzXmOHLaPhqG8aesLcyxjoqc0frp27Iyjt9tuso/ayaqNmrdp
	 su4lBUG+Ml8rQPYk1MZlMKmJ4WDjNkiWVWzR6BxNR8N4F5g2jYfZ76NT7jYFpkSmp8VZs
	 6lulqZfr9LxVmfDHFrp2+Alwp/zvQdkppkT8jTkTTaEMa7AtrodQlQk4fa2im1OlAgGzB
	 zj5OZvAHnN1UZ4s4fm7zwKwrrYUaHdzm8jjhG4ZD3rA7dS2ErewiUFxARMvr0iRmH1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mIisFuBb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vyxk5mt3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA9B8606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 09:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA9B8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mIisFuBb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vyxk5mt3
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87OQj81432557
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 09:02:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JOo7zRCSAUuZ5e9L9ELIVBpGj1Fv7MYHnW/LXiHey34=; b=mIisFuBbnnRUEHv4
	jNUuhGPBgC7YQLsMNvWELqKbfozTW2Coon1K6WyksTg2eepc1PzuclSC53FuWVET
	GvAhavqA4NN6oDQsNsaaQdQbPbwaRvlbRl2Zn1lbGe/firEVM5NOsMO2vS/0VCln
	E1e3HwsqBQHuy0UX71m2fKP9IBZSIdHaWGZmbILiHvovs6R1vg800JzflLVZOioN
	WnMLqWIuLf17mj3V3ASf433SNth0b6AXF3bk/UI4WQpcPyUXSepVMQzDI7/YFG+B
	B8qQ7jPB3yThZVd2xgX1DmuS3dJAEp9/ofGp2N1+VojEwBZYCONXU0nfXf8ogPZp
	FWyohA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp8c63-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 09:02:13 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99082f450bfso405904241.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 01:02:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796720532; x=1797325332; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JOo7zRCSAUuZ5e9L9ELIVBpGj1Fv7MYHnW/LXiHey34=;
        b=Vyxk5mt3bwz4Qw5s9tQ9+dOk2xpbo9Cf6Mjfj45afbd+Qw4FR0wFYBdK186BzxehyG
         mdUmvBUkz0dOpMpuG9As7cm+lARI55j/QlVmDR7dxY1Rgy0tSqyvR65pQ9bfiguzpW6B
         zQbvrCF5lOvsgADiTpQkrOxbo7tYbQ1aTVLq8MxdllHD4SzD5tEnlrm8iRppqyJgG9zP
         kPnp8nHhae9v9PWiMRGlQ8CG2mbLrvMP9DOmKAdaXFjZdkdr/iqamqJllaHRCl8dNKE5
         4R4pRIfEnbzMAhhW9CtiEFJ36gMFVsNkQrx9nesUCNoVqQpJoGei/Y06YkkS+zRcCsIS
         DNRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720532; x=1797325332;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JOo7zRCSAUuZ5e9L9ELIVBpGj1Fv7MYHnW/LXiHey34=;
        b=hdG+zxvMaxuR4oR/heanRVg60PNa87Zj47fzRKA8yGMmYgaD+qqR83tkF+MOriywRY
         w45bjspGMBdHqkruxAKt/Ma8bRGOSvFH0V+UVZUVaGhQLFb2dR8q6eSOa5f/0EPZio/h
         4zXWW7cOXLMSfJfquI2Ol9RN+dO68khTiChJfXmxMybElACsNP8cgmoy/cnD0/XY8dUy
         hXe4oBUbrOEvdWGSANzAv6OedQwg3H5eFiS91qhx7IpYAjEJl4+Wp2tNsu4gFfrcF6dk
         Rr0zcpyO34rOmV82DKnja3ThwCxEguzAqXKGBmR/2+FyOGV8BtQNeb7cAf1qqhSRlLl+
         +Uxw==
X-Gm-Message-State: AB4q+uHXW701N/gof778xCXSIhZG1E+Av+yN3CtLg4uoylApPMRldq+k
	bc9OsMusQkzLaIWNvzoP0XhQIHgTK+M0UXaxqpqqw2HwmhpQ4nNnJO2HjeTvFnlYE1dCnioYK5O
	1s3P3VPTJe1X/jUUblpCKUdfBQ/jBCJKMqnLFZ7nA3Yir2ZJdRCpgOH7bbtoF5KhjDRBd
X-Gm-Gg: AZFdTZdhjgHIkF2jbnkRPSrlMM1s6xQPAhju8p/QNt6IZhBuaVOc+pq+neMwwLjStX1
	UHCmfkF9zEDFJIFwUQuMuAmLzK5aVx4xUr4MRtnylN2WAEdJ7dTTNixydnoTjcnJOjIpEbPP2lI
	Ogey75CoSvyF6T54bUPGWLo8uKbkg4+1JbsmQyM/dqhWAHVpmnBUMW2V+D+4Mf9u3dZUPVuTnM+
	tuTLjxwwwt8OlYqHgQ6W80jn95sfTrZcvbBhbyXZvcGPmKTra/lTsAbRXnrgVXflfDXJ056c8qh
	fvt3JOSVJb5OxbGcKucUKuqXep1enrNbl7kQKkWuGgXGve5ZQ+hD3AALrSlhHwVz1/jDadWSCxW
	BYW95fZW/VKh8p8e9fb5hAVBU7nOTKEk0lAtqclfMEnjsl4zqLObwCcTbg/OQJjZUtyQiLFZ/7j
	No2DWOyQiRlsjzNJKy8YdqzuDve12sAu+xyksN9yec93pHmy4LrPQWz20xqHY40w==
X-Received: by 2002:a05:6102:3f13:b0:7d2:7827:c03 with SMTP id ada2fe7eead31-7daec870a60mr11828423137.25.1796720531991;
        Tue, 08 Dec 2026 01:02:11 -0800 (PST)
X-Received: by 2002:a05:6102:3f13:b0:7d2:7827:c03 with SMTP id ada2fe7eead31-7daec870a60mr11828394137.25.1796720531513;
        Tue, 08 Dec 2026 01:02:11 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435dbccsm31383348f8f.47.2026.12.08.01.02.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:02:10 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Sean Parker <sean.parker@viasat.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Stanislav Zaikin <zstaseg@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Iskren Chernev <me@iskren.info>,
        Abel Vesa <abelvesa@kernel.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: Re: (subset) [PATCH v2 00/11] pinctrl: qcom: fix and extend egpio support
Date: Tue,  8 Dec 2026 10:02:08 +0100
Message-ID: <179672052617.7429.6230989008824511915.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126-qcom-pinctrl-egpio-v2-0-521fb057d3bd@oss.qualcomm.com>
References: <20261126-qcom-pinctrl-egpio-v2-0-521fb057d3bd@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX5o6xcaNoPQVK
 v97C0bjk/Py3jPR9mX2yyvjK/jX7fMMuGtm0CwKUqZYK6d3+IOA0/xLvAbufyDrsgHiHvfDQK9N
 nq+H1s/QPJqTUAAOCvi6fUqdopm2oMI=
X-Proofpoint-GUID: PikHYNzNQ7dAfa2maEZQ126QQGN21HXC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX1ZKWskrvLa8K
 cunNe3ViF6aOrRi+GhHNRnvk5hDD7b4uWOCumRAA0Cjexl5Q8pqQD2T3azumsyRi4aJ+6JERaOu
 WVV8c1IFhLJNIGCROJExkaVTCzjJI1Xut0Ai58KDSPwDDofIQTl0S/ilclGJYmHMUO/A4U5i7S1
 qaStDxyi8mLYrJw+21DQ1AWrrIAvhfid+F7DXIDn68OrO/T109NVyrKgQHHqQudD3l6obhNKWc3
 +WOMZUKD58TCijbIf0qoXly1nmSQrbZB/5s/629oYSJNLIl6nyeulRhybDWWxZsIn6cIR3c/Y9+
 XlvcJSUlBsLuKtdOsc/+fbdm6+29VSLtSKUOB+Rs7TDQfnZ1OoVjid+7pFVsXg7EpKa5cZUb/HG
 JqkwGQi9IeSlUiUNKqWa/5B1wAMIu7KZGgkUamfK5J5LvTh6s0NacysMra7oLkTIWrldS5N4fED
 mfcdXobZ5b+inJye8ZA==
X-Proofpoint-ORIG-GUID: PikHYNzNQ7dAfa2maEZQ126QQGN21HXC
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b17c795 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=3FmSG_DaQpiI3iZ1DfoA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030


On Thu, 26 Nov 2026 11:21:04 +0100, Bartosz Golaszewski wrote:
> Several Qualcomm TLMM drivers still register egpio as a strict function.
> On those SoCs, a pin muxed to egpio can't be requested as a GPIO. This
> series converts them to using MSM_GPIO_PIN_FUNCTION().
> 
> While at it: document egpio in the sm8250 and sm6115 bindings, and add
> the missing egpio function to sm8550 together with its binding.
> 
> [...]

Applied, thanks!

[08/11] dt-bindings: pinctrl: qcom,sm8250: add the egpio function
        https://git.kernel.org/brgl/c/f6c6ab375b98781120d5b249aae41c412ca584cc
[09/11] dt-bindings: pinctrl: qcom,sm6115-tlmm: add the egpio function
        https://git.kernel.org/brgl/c/a2da235569384a3def7dfdc46f2bf4d051fc8742
[10/11] dt-bindings: pinctrl: qcom,sm8550-tlmm: add the egpio function
        https://git.kernel.org/brgl/c/d792d1f087a1db45cf65acdc8af07058daa6d059
[11/11] pinctrl: qcom: sm8550: add the egpio function
        https://git.kernel.org/brgl/c/93662641ce6d504a32e5a2a6ca9def6d3d9296d0

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
