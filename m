Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140410;
	b=OFUFBvJoUKTT/UAzwpv3v9g/zG/W23afJzg52F+HjbxUbyFNUIP81dN6Dm5sVdo/vmgN
	 WO001uKA6gO6qFOtA9+VRPvbslfpRTKsWRi4Zl0Yn0Jb3xcBIU0UGnHkMYjPOgxk74QIZ
	 khVwKWV1xWPlVud3lpIyKjvywDTaYO02L4C7oVgvK6lEbhADGlhfy0E8UW5bFkJwJbomE
	 w64ZwVTZ4rEqOFTLq8oqrbPMpHE1/ClLuv2+iSS14nB2UkFpiLdhJw5wnZ/PIP1Tu6lss
	 Gb9uTsR2Z5qPOIo3uB5AZF/JpxT2kNvpOUWMMMfjdOrn+agAsKsCz4XDExmMEq/5hzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140410;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZKqkYyhseRr22CvVDOcuOQsPhGF0YbiTH/RfcW6khLQ=;
	b=cc+kZv4XFw/Fl8Il8GDarP2bP7DkoX5VKP0EVV36u8+DYKNxs2i4rXk+HxZCPiBPUGTp
	 YxiePBdxu9klS9AP5hivlDGxZk53D4RUy9hPdnDuNZ6acX4ahUvEeLUN+vnb4hQGsDTaR
	 DRtdNj4B/JDKdV8WwSiHE2hiDzFev209JQHkKTUMLx/klSyr5tmK7KPWTxqttDhla54v2
	 MpelPf6+lUgXZJtiuR86GHOrCXQzhXPgxul2R6x7n0dwrC91zMAN4GhpuRJ8BsMxf/ejj
	 70D5og50k31iE8FnMWa3xijnTfBn92S4nB/NuOozZ+Z1f6NmHAVFZFzKsv09HGcdw6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=egyMQU+V;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GhA0Ek9b;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD5EA606A320
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD5EA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=egyMQU+V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GhA0Ek9b
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6jBU1996721
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:53:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZKqkYyhseRr22CvVDOcuOQsPhGF0YbiTH/RfcW6khLQ=; b=egyMQU+VtjtnPItx
	lO00sfKrmANxEmsFbMtr/PwTsY6OI/XJM94Ba8IIoNiNKYQO4hFDnbtFii9vZ2MW
	H983vY2H/inRj3od+SCllBVWZD/7xVA9oqrnPuCQMFYp7OPUUdKFTSG9qonawhP+
	TG41UbtxJNvf0pLUH1o8Nq6RcRIJT89XLfIwaOxWYhyvVed7SuZPM1++9fz7SUbB
	OKZPJwE3SDM1hRMDeXIl8VnYkdz+DQbGv53XEr5Dq6zu3gr8VzLKCE5AwaYXWEs/
	IS2jvCvrOT5E6t+MCbaQnO2iQosuOeWIR1vb9Kn5NLunTVI3rze9VZOb842rvXss
	4i1+4g==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbm3ev-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:53:29 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5edfa1bf94cso254102e0c.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:53:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140408; x=1796745208; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZKqkYyhseRr22CvVDOcuOQsPhGF0YbiTH/RfcW6khLQ=;
        b=GhA0Ek9bCBqGehLo9dv7qMJ0CDlBV/P1xg73jHVqWIVxB5UN1VhWtqCVvkVD7bYSQK
         SRatTiSMaKlaseKmy2ncxtvllB1vp4oqc6/1pLU4VUKzK916vmnbptl+A0CiO12ohlL2
         uJ9lZqHpYJmPr41rdFv82rDPfzGnUoEQi1BIkMSxkFMDp37Wxq/LcJ/fq6g1/ffT+3Ev
         RIGn55OQAR99Nc4pfxpbd7Sg2xze1j3dYYf9iR2zLQgW/SiHhNZqOVD5S5N97+YNhSn0
         t1VBhvcYjImPG8JLcpZQHZuHRPke9u0Nl2rnlqYUzYWdeyZ09pPjkr8nZ7ckE9CuNqdC
         yk0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140408; x=1796745208;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZKqkYyhseRr22CvVDOcuOQsPhGF0YbiTH/RfcW6khLQ=;
        b=qXTG9engi70WYt1aQ1JSMvSxuqp+bAJRXU4JubtHZci8G3VS6oKlJHTn6ptBpSYlMq
         z09XPRcC4RbPJ9J2kW27hmaFZzHuHtgMdpmdCmPpV+lqYX9/y8ueSA5C/7PUWf6nYwge
         UP8UIvYXBpdpMZN+sQ8duPmFFKk/OBKKPiqX1jmjzBMzTDuMlRaMF5VjU70vcn72UQXl
         0ze7bGsLiz+vmEp5gB0JcLtorXUwYkDGDRhUMWLslAnAj9Kxra5va8t3lN5mk1ldK2fC
         Q1F4Ejo4+nBqezLJBCEJF4URxJbqt6oZDaMlhHLNvGyxWMLmLHfRbuPBut2LdQhpn7QE
         QMGQ==
X-Gm-Message-State: APuU4Z+S9Lk2Bp5Tztb4tQIerjH8Ag2anShe8/nrURvns6NbdNrvN9OX
	V53tTkVNK29sJtSpEKfyHjKuKCE4qJ2eeeb4mSafpPCyLwzMLjayjpvbSMxz8I6R60/rBAs0gf3
	u6UxgPXgOaBDvUAu5cRlQRC+JENw6hBmQgyIW8oUbdQ5HvG7NeJcEUV2y69/NwFX9eEqEu++syY
	fB
X-Gm-Gg: AZFdTZfIMeb4bP5F7SwkeX5RAST2nZ1oJ57HhnpD8iBwgvaH49hWPvpHGswsblvYFYZ
	TlLeD1L43MmhmdzEXIIhFJtFJ8HwCPl4dGRHGEQC/EVbMx87T8y/38JkI4+r3hATtBpHSyjiHHL
	jptubh1LhM60nPXvPA5m4CrvrtW8eQXuLBcov950fYhkqzsB8ATIqsBc3agZ9lh3yRBtDetQ6mp
	7jvueRc4bMwOlxnojgf8YWikwtZo4g8y21uPb2zQDRkfS+lF7UYNdfFEpuSFnaPqYVF79JOSZI+
	LQRYjvWdxT9h08VXj9HJmD+4+1DoNcrKtiVKzw6xXkVqgy9vDs82bpUR9RBiCOsOz6ms94AbKmg
	lVvkQLRvqpFBYUDUreRYrWncYKEqlyiMsYy/Dbtif0HFDoNhRI8ZoxNWKK7XzrRwWd7xwZw==
X-Received: by 2002:a05:6122:6b86:20b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5ee8adec997mr29328177e0c.1.1796140408327;
        Tue, 01 Dec 2026 07:53:28 -0800 (PST)
X-Received: by 2002:a05:6122:6b86:20b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5ee8adec997mr29328136e0c.1.1796140407879;
        Tue, 01 Dec 2026 07:53:27 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm292047966b.26.2026.12.01.07.53.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:53:27 -0800 (PST)
Message-ID: <2a447b5e-5465-447e-b5ff-8a7fb9e89f2f@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:53:24 +0100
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
Subject: Re: [PATCH 3/7] dt-bindings: pinctrl: qcom,ipq6018: fix the pins
 pattern range
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>,
        Sivaprakash Murugesan <sivaprak@codeaurora.org>,
        Selvam Sathappan Periakaruppan <speriaka@codeaurora.org>,
        Rajkumar Ayyasamy <arajkuma@codeaurora.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Martin Botka <martin.botka@somainline.org>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>
References: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
 <20261201-pinctrl-qcom-pins-pattern-fixes-v1-3-4cc1a5c7ef72@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-3-4cc1a5c7ef72@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0eed79 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=8fLUPrMjOBglEAzZzx0A:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfXw9c+9yPfbEpg
 pgWdwufjTP3UTqrDxfawULZM71LWC1k+gxX9b8sWzIOQfGdA+mbzrOICjldMna8Ug+fd85ensZj
 B5WQgeLFRNuKpwBh3+L1Ro1wGtbg+D8=
X-Proofpoint-GUID: dSevmCCMeDbAxqloxamOmOIoNMTR8W0z
X-Proofpoint-ORIG-GUID: dSevmCCMeDbAxqloxamOmOIoNMTR8W0z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfXwUTkuArc33N8
 w5UfcD25jBcV/nbCHBvz3IQtQcSD+dyoo1gGoZoN3T20nLY75G3R0rbPnT35AUeYCD+P6OPnd1U
 VcaRV3yA84cxRmJKB2zFhjXY8UTkjRSwarXAz2B5ZdZQxpDLU5GOMfMsFvNez27Ipm7e2wZTi2y
 +UDxK2FeCXL3+NTxmn5W7kFvMUp1F/nab4iDHZTr/jhTOEZNKDHx6D9+EPDudKwZMWgHypzq2H/
 Q5mS8WYnX0Y+hfp2PzGVI0OPda/ejszPCKAuAwNvfpU3FziPwB97LbkZ4Nq3qBEPiUT5fEzErBy
 YyqZRqV+01GHC1dUTuJbt6PpVW+tfy9Ii4wMHthzOpq2+jrXUQmvaFEYse1AYbheEzswR6ynIk9
 oOmvrA94qJhzU3iW+54Gsbfrru98gvsGCRxI9sV7IPFnJX5O1486krNnp0C+W7fWHHrnrqkQicH
 P8Qpj37rvfkfJ1wXSrA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010063

On 12/1/26 4:47 PM, Bartosz Golaszewski wrote:
> The IPQ6018 TLMM has 80 GPIOs (0 to 79) but the pins pattern accepts gpio1
> to gpio80, rejecting gpio0 and allowing a nonexistent gpio80.
> 
> Make the pattern match gpio0 to gpio79.
> 
> Fixes: eed1015c4c42 ("dt-bindings: pinctrl: qcom: Add ipq6018 pinctrl bindings")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
