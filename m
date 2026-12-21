Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851345;
	b=Y+2xkvSqPfNjKRP01NkdctY30oHiHB+Z0wHfFez6z3aSU70wDJpb8z8hLZpyx/ZMQdGz
	 MtONhfFi75HCorrAQ94UqlEg7MeE8sfNvoOjwtlLj1vbn6q+3SXjbDKr/03tY5PaE+yZw
	 eDF3cNxQajGoD/zIpNHK37B9fqAkso30yYAy/m9/VTiSybO8T1XR8xoebKlGsGIAW5tep
	 rUk0NaPs0Q3wQlNVpqeKNURHvo3+5Fq8gcu4cTDIPNhCYI5VO9KNvsN7rA8SG5kjNMqnx
	 egVHMoZRxRcuo68xS8aDD29kcmWKqOFqEqPTURfcJPrHud81F0tweQof+hdP1s1eD5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851345;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6PMIka8UrQc2xDZaGRUspPMWTLnfN8JUnjqPMJZ7syY=;
	b=VK1vlSmLtsJq0o1J/A/TOefe4bb5k86qk+Hlu7pdf1NkrbgsjrYmVvKnPK8hDApUioHy
	 CFzkNmAMowlJmowC9hPvV3dyyZlMPpjEcjMPzj70sV3UV9jpSuR7UmRjhCRJ+4CIYMLHm
	 0KVnjC0sqFsfAhiQseRa8x+5pTd0oOJJigyh8/e8LENByVGtiOEOOh3gAdYEqr6ZvQV0f
	 YdTo1fL4yVk5fi7N548R5bN9SONAsN2lK5fmyemDubw70oKJYHqTFsg8jXLfrf4DFWDWX
	 G2STNMutzdVoWCHZgbcKp41thhB6HUa8eOuz3/8tGzsqhn4HWM6p6DYA5CRz+XYPMfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dHo+AEjK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gmFcNmeT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DCE0606A334
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 11:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DCE0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dHo+AEjK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gmFcNmeT
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9nhKU2695727
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 11:09:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6PMIka8UrQc2xDZaGRUspPMWTLnfN8JUnjqPMJZ7syY=; b=dHo+AEjKYst8pc+P
	w55P0niDBQHHxfFBOHV0GwLJ69lfzHTGXgkeC3yvwuHcbHrz1tjey9ltbgJdLC4t
	5d+kLGNQ7PA8I6f6RBnSqLK2aqA2a5qdLEMc43rHbirVmKJfc5RkEMJY6MA6lYVf
	y7B0oP0NwJb1Pc8SJsCGu82uv8Bi6CV3ZKrnTpLK8RmX6BgozGFApsZm7JwIrvxs
	AvjRC30kPczp7P3apWivcg2b2TyDMBJwVpkcze8OR3tZpt3jotWjPZ5pid2p2FAu
	KHeXGjgmRLblHcAtbqlLG1PXPh1bPS5G5JOFhEQeqLNpbPZ8oVYjE3XkS48hvmuT
	Yt1jdA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jrxb9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 11:09:03 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b3ed724ecso140696685a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 03:09:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797851343; x=1798456143; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6PMIka8UrQc2xDZaGRUspPMWTLnfN8JUnjqPMJZ7syY=;
        b=gmFcNmeTE/42Ov0Mc7tV7pfGIp13huGq4bbu0Bpg42wtxtQ4Y7vMJs4uI1pnDg6hGw
         EFv0O4I7EDjdZlprFJ60Witk98omk3R0ktJbDyDvGM+d2y8IWRVwAztL6AhwFex7ii0h
         gUo1X78SSzLn0a50ib8YVlgNZyMgTyMVvLPn9jhMhq0xYbeqLX+XzexFsK88OuVIcoHS
         BpgTXs6K+2Uy/uFjHvjhsILgAjF2KYb/c5ugJrk5wF2iKbE1/ISa3o5XHq6PLVuA1tZW
         EEOUxdvFSI9UNC3pbvJx88v3dY9QT0Yge63qGhijvAatcb6xNbI3ThCxa6YQVsjZF2rO
         fLLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797851343; x=1798456143;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6PMIka8UrQc2xDZaGRUspPMWTLnfN8JUnjqPMJZ7syY=;
        b=yp5CpBecDntU4DXAABsykQVgJNp2PKt1rYpY2upevIrAEiOKibhvh/j9y4CSgIYVp/
         9PoifQHvVvc4y1MKk7FqBq99mgD5IIHg3V9GKv8c7py8tmm7PZh2y7fQjG6mXPlbm/VP
         RBoEQFxIXkDnR6lEvE3pDJbdP5vC2s5oSbVBSXDj/amrTSfrDQG8JxX0FTvK12+QHaEo
         8O3frf3uxVRgHq5DR8SJqBIS6nJV02opmcd5a02rJdCKyHWu3U6hEtDylm+qEDgpfUxm
         oh7HJk18wcDQNWQZnxEiWuMcvdsVGI5pN5V20G1KHorYeZKDdWu90nTLy9YfGzSXSp6X
         /SaQ==
X-Forwarded-Encrypted: i=1; AL+hErGy+kRozxoOAXGxKx9SCk9g3KTAq3sbZ3WMIRYD4B1wUZgBFWqSbtz8xuecia0aE94zmQ727mPNUZi7624z@vger.kernel.org
X-Gm-Message-State: AB4q+uH3sMmbyZO1WhE2lRRgXwhYnVhxrQ+Xdz8uab23IYcJB9BtMJR9
	ic8D5JhtWwPfHwTy/gQnwzrKQQdiC9QokeUBOxeLBxAH0zOTYGc6iyDf3o/pjjpkfQZWEp3t5BD
	4VGrtexlejQS9WVgvmD8nCqMHr2cYOW7k+3IhezLwldsmAuciDOaqLdwBF6LLqbSZzMlD
X-Gm-Gg: AZFdTZdAL68vf4sfDMbxZ33sYfDqJOupoNUdEtR3W9C3H3fhN0eWYspKtPDdsa9Q9If
	u7EUyncTMsT3kolumRr0JfEFA2Z0QuUMlS8y/XxI3xh7TsatpDlE/W27f4XmRhGJMSYoyjIG6dT
	9n1pjIRCSSg+InymFiqXDmpuueNYU+G806UCYnZRPDXIct1Kkj3jSIhUAwfAmGW4nzo0M5V72UN
	4dzUzxAfOuYGZG3SwbE/eO7rKO7fy485grhAXIHhTv+MkdPsNtPxVHiZcZlm54YnhHgPcEKBJG2
	pRlCKdNU1LOdxAgmKqtVoTYNlLJU2vu0II1mQYaTWB49//tBjWfoC7IjuzcSNh1GO1ZSUdGSXCQ
	muuk93ad0baIgAdnzzaR8ZOyY3oZRdpHKhi0HY/ntZhSwzBG/yhlrpPFNU2K46eB3VNQPkuzpob
	LsnqynCg==
X-Received: by 2002:a05:622a:2606:b0:560:7707:e7fd with SMTP id d75a77b69052e-5607707e8c9mr96140981cf.1.1797851342763;
        Mon, 21 Dec 2026 03:09:02 -0800 (PST)
X-Received: by 2002:a05:622a:2606:b0:560:7707:e7fd with SMTP id d75a77b69052e-5607707e8c9mr96140421cf.1.1797851342238;
        Mon, 21 Dec 2026 03:09:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f33b6sm164818066b.46.2026.12.21.03.08.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:09:01 -0800 (PST)
Message-ID: <5e7407ee-c6ae-455e-8d11-507c29b7b31d@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:08:56 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sm6125: Add cluster idle states
To: Majid Hajiheidari <majidhhdri@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?=
 <barnabas.czeman@mainlining.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261217161628.18833-1-majidhhdri@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217161628.18833-1-majidhhdri@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 7MoNvwvH3Ratqp-s2Gj3D4eJF4LHqGYd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX/fcJniyczQBE
 3uJNvhGXcvE+gag1pwAsDmqVCR0iteBpaB8h6pXX48ws46ImFrIUwdKe65sQfMwjysbZlTonM+o
 Galg1wcWCNyeLalqW9BHppEMHFwJ+uU=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b2908cf cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=R9IUsA5V4peNe__WlN8A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: 7MoNvwvH3Ratqp-s2Gj3D4eJF4LHqGYd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX+vkJ19q1nJ+1
 M1zxfXk50hmaCBYUaSVjid85Zl6EVjKQ/AjulaW7taCgq9Z1f/YSr2ojRUvLAHjtQ/B9hyn6rii
 /P/CQOSByExNDMQCAnVo5KvF4bgnkgkigZytCn5684wbG1zYrBYuLernmRV874tA39fRvfX9crQ
 /8Web7jF59Bn0up6/EWOuFyU+dU3q52rX9m2lcNXt+YRutRBQh5cbtrUUR4ldS6a2wPHkKZTrOH
 yCOpjpXen+tqvOBouWLjGPhHqwTuGFIi93Knvd9jWzwBcixPnPzo4nHoL0f8uLcsl6sJ4CjaIVJ
 US8ZcYKIeSMNDTDp9bmAr6yFidJ9hVTZ2T3cI3sRXCpI8ocS8QEgYMnwqPuj8O7gdeSTv5saNK9
 Q2b/EWAutJI63nUCg6xt4ROstwoWqEpoNKVMqj1MMqrmq6RMgPJ7ARsRFazrMg80adMZ4estajV
 J8wadU64CyjckJd2h2A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210029

On 12/17/26 5:16 PM, Majid Hajiheidari wrote:
> Switch SM6125 CPUs to hierarchical PSCI power domains so the last active
> CPU in each cluster can request L2 GDHS or L2 power collapse in OSI mode.
> 
> Downstream trinket-pm.dtsi specifies CPU mode 3, cluster mode 2 for L2
> GDHS, and cluster mode 4 for L2 power collapse. With the cluster mode
> shifted by four bits and affinity level 1, these give PSCI suspend
> parameters 0x41000023 and 0x41000043 (matching agatti.dtsi for L2 power
> collapse). Latency and min-residency values come from trinket-pm.dtsi
> (matching sm6115.dtsi).

SM6115 and agatti are an unrelated and misguiding mention,
they're different SoCs.

> System power collapse (0x42000343) is left out for now, as it requires
> RPM notification through MPM, which is not yet described for SM6125.
> 
> Tested on a Xiaomi Mi A3 (laurel-sprout) running a 7.3.3-based kernel:
> PSCI initializes the CPU PM domains in OSI mode, and pm_genpd idle_states
> confirms usage and residency counters incrementing for both states on
> both clusters.

This is theoretically good, but it's implicit that you tested this
unless you said otherwise and it doesn't help that you tested on a
kernel that's much older than linux-next (which is now tracking
what will be v7.5)

Konrad
