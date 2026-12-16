Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429448;
	b=DHmAC6egl5s//DAQG8TZoR4hIzJqHPx50AyXA8cEfB8FqKufOZDxXnv/pw5Xo+T3YB4U
	 bYNFhdEgmOpM2qYPowOwBVGg53tgvdYpgcHePE9CjOwL43n/Rj0TwIOlSlL/hFkfvVjY9
	 qiYBxmpvZTtgx+Nj5gsmSrar70A9qgblq2fWyOb8Z9NBEl+hIuKKCe60LUz+22DYSvIY4
	 uF8Quqxg5WIYQrI0tp6sSP337AS9W5t8l7qSWF5KcljB1ebo42WPRSDR1xUmuRO6mOPVd
	 MRbsa6oyNxY/FyL3zCOzXCJ4STXg8miEHXr7X3EoGAnrnbZ0SmS7jDbV3EY4OSJ4tVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429448;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yW3tXearAHvu5d5YXbJxDjpGZH9K8D9RINuLdtUmkiM=;
	b=kI9Hlcg5iiRSV9oeB1M8qQsph9jt2JOHHCxL5tr8Ao3tTbd6zdA4tAwB9Tmo5oWepxV4
	 M/4k7Yjlp7DZAP53LCZX5aKv7Hm9xgFKC5vBvzjzcmfgFpvY97PadASIZEWaO9fWjesQi
	 Jt3o9y6MM+XFWT0AryRJf/yTBWaN7vvqtIwFvR6TkhRgYaT7RTaTpPGgTsecY3l/lUmev
	 oJkIr+Y4Y9n03KXzbz5F2OtkH02YAZT69jWgmq7gP0VPudhmV5CfQRiOeGxhz+e79h591
	 0+67VjhNklI69kkqZVyt3EhT1VBQfummNn3VnPGHurEVpHzH+Bmq82LKhrkYd4ZJ3dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gYpJVOu0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="O/0qP9R4";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D173606A329
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D173606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gYpJVOu0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O/0qP9R4
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb4F01449709
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:57:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yW3tXearAHvu5d5YXbJxDjpGZH9K8D9RINuLdtUmkiM=; b=gYpJVOu060srhc1n
	35SnPyWoPVuSKNFBmXlDkEUuC5LsSc0M+gf+SH6Hv9nI7TDnLU+vnM1h+sA5JWhX
	s1RIC1glWebVSkSle3ObszngwdJV/H+UkwejGm83//OSBd/qI9iHylRUi8/095mO
	CD0jucD7p0Qo7srMoahqfwA9l7MaJBoIkOXc8TeAKVpSdhiTG0GymVqKBP9f4TaK
	AYYxP4TZ7zc1nme/x8j+aTC+wDZQaE5vnQ8Yarrnzg4WS7P66LVC6yXleqGPQAZe
	hmL4urFXbda3/fEiH9SjOx1u57rGGLjfgLLEAtIv+arZ7M22J5SzxImA3R+SxehW
	AJhfeA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse70pc3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:57:26 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e7c8ba388so2790381cf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:57:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797429446; x=1798034246; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yW3tXearAHvu5d5YXbJxDjpGZH9K8D9RINuLdtUmkiM=;
        b=O/0qP9R4vtPPcJnJbFi0SNO2X+zbM/K+zl0s4LBze8bRmHhV6cuMYEZRubXqR1mTRI
         Nl1uFyUEczifr2sEfk9vqij7ySRXQntUhRihugdHtSi6CEwjEbU0ekdlVF2auHWOKpNA
         yaWiPPRcmnQPVgvO4EUVgdojkrvbbQLvT+CD/rCLrfvJhTF1/grCKLLSQg+Sn0iHBKmQ
         gvBbxhfkBHD/VIa+WVkyD91SYkRgIspFJqQx2kVsi2uUUZ2fu9WfD+xARMeWNv0zRSZk
         aPUVAB08siwCzU8f63+q/PcEMXqINnWpwxqr4me/Kn2hX0zrqsve8LpuKmx9r0fPL1tJ
         94vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429446; x=1798034246;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yW3tXearAHvu5d5YXbJxDjpGZH9K8D9RINuLdtUmkiM=;
        b=z2wSrQl5+GfaR5YEDrPtnDNEx4UrysWLPQm12g5Ke3JF8bf7rbCcMsfMS4gSQRMUYt
         IFuZnOoKh+o2TWwJqD+lMkm4HKHhTDuu6YLBshn5h58tUZH7WvqmGT8iytuyL33kviFI
         i/sPGJTQGOwPomhSdsm+q9OyFnxmW2p3Ot7bmsbHP85F8T8dhZ5stD6ExBYyzBCvQ1s5
         Gl/jN3iLZX19AatI0t8YLI9XSILFTvsqDnY2OArNBqunAR8FXAGfQZgQochnD/LbKsij
         B/QX3a3RPsUU7/N8lxLQm2rFKPzBCDqQ9WKV2uu8PVAkk6yJASWUd31JWXN5Lx2OP7Eh
         HHBg==
X-Gm-Message-State: AB4q+uHFjqRoBB7jyNRHUKuyA734gQGfKZYF8EuMWtpAa1wCECoVGJ0u
	Uy+EXCG2wypXMOU0oND26lk3GmdV7B/eBTw5fOhlOP4DVONsaaDEin+k10WbMpefBsCgeQ/hpPs
	JymnoRV0GErfMQSM9zRUshMX6BLdNPUG1PGzpBah3yRARFr2DF5U31z+bERckh7XKa3MQ
X-Gm-Gg: AZFdTZdekaJwZrw++WNftvwN8ISy2cghUPXQ8fSTPMYGIqPjF+3O5lABXVwqk99l3Mk
	bBEwGJC/XxwDqITryND5bFpskiF+wG9OeJAjzrl+et38dt4abDcNp0wmWnWaeS59BLYTjNc8v44
	WFKivN6Ugn8UsmChux4NtBVUnzCWfDB+FuL0rR3uo3fhrkzFMMOnvvkvMZglAJM9lSHJt8n/+OH
	cVehBsI27oQRwXCrkhLFUqF+4HlI93TzbghXHrs3UF1rOtrojFgPfdvLAaF94wG79mlBR558xpm
	yHaixa3m6wnToatjUVDWCH1w9MlXY/RPBvqURvveMWr7zZkMHTk9HbSo7ZPjnl2/ysr0+rgW6Q3
	QZEarJ85GHz8Hu2ZF/CLtn1SeSfUMadA/hRf8FfhVp6Ly7rnqb7tj6p0wSJZ9ucZqNETdZPFBzp
	bXitlo5Q==
X-Received: by 2002:a05:622a:8d11:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-5603dcf1f8amr50734201cf.1.1797429445587;
        Wed, 16 Dec 2026 05:57:25 -0800 (PST)
X-Received: by 2002:a05:622a:8d11:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-5603dcf1f8amr50733821cf.1.1797429445051;
        Wed, 16 Dec 2026 05:57:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540400a5fsm1216573e87.41.2026.12.16.05.57.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:57:23 -0800 (PST)
Message-ID: <1a034dfd-a8bb-4b7c-b281-a313b325ce31@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:57:19 +0100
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
Subject: Re: [PATCH v4 3/3] arm64: dts: qcom: talos: Add Talos Lyra EVK board
To: Ruchira Revdekar <ruchira.revdekar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Avaneesh Kumar Dwivedi <avaneesh.dwivedi@oss.qualcomm.com>,
        Akash Kumar <akakum@qti.qualcomm.com>,
        Khalid Faisal Ansari <khalid.ansari@oss.qualcomm.com>,
        Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>,
        Vishnu Saini <vishsain@qti.qualcomm.com>,
        Nirmesh Kumar Singh <nirmesh.singh@oss.qualcomm.com>
References: <20261125-talos-lyra-evk-v2-v4-0-73d768714a5a@oss.qualcomm.com>
 <20261125-talos-lyra-evk-v2-v4-3-73d768714a5a@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125-talos-lyra-evk-v2-v4-3-73d768714a5a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX3Ja7skt3rud1
 A+deE988WUTDt3VLz6pBn7EHwL2Zsxbk4gltqIm+Ow2YGcU+cjL4VSfcBHhaZ8wt2JKQf/GM/Ck
 ZZPqwpHTbVeuLmpZFeASmKaJmMKwl2E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfXy7rPCWHINDid
 VQz+MtwGUwRhx9g7PxDlbFxJQeNh7uGGhf5ntyWCP67tnw8MEhZxFcZjKdNZhgsWmR6DgvtxAXc
 K+HrvarTm7e8ndlKSw9YLvUdrklWVUGx8FIQayRCByav/sxSfTkRmkx9sKl39lS9ToODkCpGYHv
 QUSiqg0rqnHEkgagPbEI6NXZw99k3XO4pCZDjORDjPWHbhuVFL36Dd1k7NYMGoiXW6J9yYbEbyF
 EW7KvzL53STBMt4SRbxvGJ3c89JYhmO2W930oRlcJnX4tc/MhVNliAzn5tXRaeBLz7rXWu6GoHO
 59BpmvLChFqriNe1PLsXofG6cxpaVKXdJzGvRVQxDmsMQDeQtFogtiCGii8fpcSnRoDyKkBTxL/
 wnQP+B9sVFn0yjJyinorpqzhMZ5tpwjr/wjqu1ydqcxenuEBD2+0Grrb7a4j770pfBXMTr94v2E
 IR/o6zinrSw5oudm6Gg==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b2298c6 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=Jp08LuN-pfzWyRSQtiEA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: rev65-yLufKcZ1aS4twCFchSQNOSFHFn
X-Proofpoint-GUID: rev65-yLufKcZ1aS4twCFchSQNOSFHFn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160055

On 11/25/26 8:12 AM, Ruchira Revdekar wrote:
> From: Avaneesh Kumar Dwivedi <avaneesh.dwivedi@oss.qualcomm.com>
> 
> Add the device tree for the Talos Lyra EVK platform which combines
> the Talos Lyra EVK SoM and Lyra carrier board.

[...]

> +&mdss_dp0_out {
> +	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000>;
> +	remote-endpoint = <&dp0_connector_in>;
> +};

No HBR3?

[...]

> +&tlmm {
> +	dp_hot_plug_det: dp-hot-plug-det-state {
> +		pins = "gpio104";
> +		function = "dp_hot";
> +		bias-disable;
> +	};

This belongs in the SoC dtsi (like for kodiak and 7180)

Konrad
