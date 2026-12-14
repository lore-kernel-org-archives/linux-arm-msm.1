Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244883;
	b=jfvFDPE2DMVasHYWYZYOFDoa7WTHzXDf/p2pCItuSldCLjXc61dPv8gh+hlM1HpQ/FnY
	 7CiqGkpgrT0PvIvE/U8h+ReaOdc6ZUSaU5FCS8hUBjcRqUxV5Ys9ANvoIDNPoNeKU0x8u
	 3Koa3ktBaZOYUcikWwp/NZgl44pJMhl3FCxTDC8M4aMRRN7UyW/NtA0le5lsADdek2KQ0
	 kE/okmBd5Lv6Cz4BzIIRX5wBsO/VxIWL1jMWNnJKCK/qjKdfuYcdrjXOlOMH3NvjSPhFX
	 aXLc1LVv+y3tKZ5A+/KfztWJqLsFdLS42W2LUiQxHo/BXA3nWjlEyjuZnkO0utjq4PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244883;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cxyVlb9wZLmjmCUaQ8oGPn5OaI+5nFO6gfCpc7kiOoo=;
	b=L1hHiNJpJAnuPgAHsZsxNdK5keJGU5JLKwread3IYmih1E9X2toqqrWoHpWPswX09R5b
	 uKvZJ6JsqjEo4+ZYmGCQNkZ/iSQ3dHbHF3h8cs/C88vlGQgd3lLIyrRBQOd5u4ZG1sWLB
	 WHaQQArZlHNg475tM/h0fxwAFwMviqtmrVNbvmDwMU5JY8s4DGCnjAEChwQ80Urf+9dvy
	 Bdle8MrvoD0xqWAUudxxwf83M0RyUOUEuOWWt+hRW7+OzHVS1BVuoQfWnNyFR3VbXgrEk
	 mvhDCbF50XYrOasmm4Elwi3VhOiPDfazGNiKH4bOx/KayEEKj7aQiyuhrWw+SE3nolw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FmQkPDuT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e97NmUH6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 743D6606A32C
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:41:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 743D6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FmQkPDuT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e97NmUH6
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAehfR1112332
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:41:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cxyVlb9wZLmjmCUaQ8oGPn5OaI+5nFO6gfCpc7kiOoo=; b=FmQkPDuT8MU5Qm3j
	zye8QsWw1v+YVFKg3aobueXGlyGqoSJUriZwWTR9JMGDbDHkKeNVx5uNe4Jqz3mf
	Ue2UEq4ts2E31FxxP6GejMRC+QpH2P0LZN0RcbaBTCOkK9Voz0CXYIZwQeOf6vv7
	uCq/22GmoxwAKCJ36a+otSYt3ZOla+wsjApjGT6BOrI1PsHYC0XgoJr6fzMVszz/
	oab0VnWzoUcAxJSh03igCwC+U8f+WfrChtokaPCpJ9p1edGXJ7qBic4QM9InO0gR
	IJkZo4mtlHA6lWl78uwUX/+0B0V+FLsKSgXmwi161DZu9ogvrzkEyne4zKjA9uNW
	pI09FQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhkwj9y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:41:21 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e7c8ba388so11063691cf.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 02:41:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797244881; x=1797849681; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cxyVlb9wZLmjmCUaQ8oGPn5OaI+5nFO6gfCpc7kiOoo=;
        b=e97NmUH6q1QBLUVdb46FopE/bK59QjPO+zbU0odFPT+XtU/3XnWjVt5t6Ap9dOVo1I
         nhDF/9VL8gelwtqNXp/07JejsG+ZHBKvPDNK6U4GyfgiPTtWWOK4t6UHk8dEI88JRt/o
         GDjaPEo0hCNr0ixVPXPJ+Y93IBSLY85D2HRJi/JTbi+YKrF2C3yJcLIyCk21DqKv2YyU
         n1hSdPZjfkaWVVTAc4zr+HzxDnYEb1TlVQvAJ6oQvE5BKyKi7Nf6QVjfSEDqGrlD2SWS
         gJ+SlWnYMJjJZW5ys2hd94MqIsNXquSfxlRbhxsRePGdGv6Q+AIqokAB7G5e473ahXiu
         CcuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244881; x=1797849681;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cxyVlb9wZLmjmCUaQ8oGPn5OaI+5nFO6gfCpc7kiOoo=;
        b=rblWJIhjaiXfsvww3MxhclbivcDFjhkCs5UzLDtx+avaWJ4sTBpl9EodR5pJMA3/RJ
         /IQQRpB3bhpSR18XCtKQEGi5DF0UDwxfnrqOFHdIN1FRVVB27j1fPKeiJEKtQtKUMx4X
         KnfFT4xyXVWMGSdtGb6q20FP6tpJ74YOkM/bADoJroZ7+xUd4cyn4dWBuAgZnNuvSTgG
         FlVR62cTw5zI+bC0GpjeBTpKqAVThivQw+VQNbhkaVE5YYbc2L5wO3c/fw6zt7s/M/5m
         uCp4IKNvjgZeGhsZZ0Kc7yN2iK1YR11fLvicUwg3Ae41FMzTSFZmR4plJhc4CQu5QJsy
         t3HA==
X-Forwarded-Encrypted: i=1; AL+hErGiI4+n9Ki2dnv0elWn/KY06hkjtd1ja5WRed7U5XJqVOjke+GHRR2B/aNGfI4bbBVuz8RR8Kki9OL+x6wF@vger.kernel.org
X-Gm-Message-State: APuU4Z8QBs3xF7NsadFbSJqpvjkVgMEPPa7bdkUmGdN7TU0BNF2VSZyt
	eLEts98cyb6pVhgkOMkHBVRufo0o+/v90Rbh4dqS3EDYA1RrlOkPOhrVaEvOH8V/8fkX/Y+7MVo
	rvpsIv/fEjMtN+nLvNFuLOGDJrrlsoJqJzZ23zfuT+OEFt9IKnd6ffLYpV4bqzIjvbAGa
X-Gm-Gg: AZFdTZfAmSq0OPjTqHClkqN9OHKMReuh0OvBTzYAZETnSNwsmckjV21uPxTDaNQ0eEW
	VDfQm14qbfdsKJFhw1Bj68M+Ze4qAkvOrr/yK40uj6env+MCyl8KKgXp6IJAt1epSlRVIzpPDrl
	amLZAbZh9/Xq6Sd6O2AtFYBKxtWfTqVw1k+bsHYCSx3sB1kInNZeYzXaCUxyUGnudfVRRFH1kFe
	iseFaQfAU9nogt0pMmifCpgGspsvCmowOcPUpvB748PBDAoKsq3d3CY1n71VVTTxj4IZS+tp5Ze
	17nSFbPNL5ft7dwxeoIazfAjEp+bLS0bKGvtTpMy63phrGGYgztAQLUkFpJ6pvPo65dEqbKCdCG
	AxFuywh9JeufMQIttlIc60/lFksFBBDtlPmDB4Ng7dnPkWyMiNMcXHcvFDj4nlBrjmgfXveI=
X-Received: by 2002:ac8:6056:0:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-55ffe2c9579mr63395911cf.1.1797244880392;
        Mon, 14 Dec 2026 02:41:20 -0800 (PST)
X-Received: by 2002:ac8:6056:0:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-55ffe2c9579mr63395571cf.1.1797244879956;
        Mon, 14 Dec 2026 02:41:19 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b68c3sm160704066b.55.2026.12.14.02.41.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:41:19 -0800 (PST)
Message-ID: <a79bd2cd-3337-4e84-8c94-215bd46ac8ae@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:41:16 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: Add dmic45 support to rb3gen2 vision
 mezzanine overlay
To: Kumar Anurag <kumar.singh@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        quic_mohanull@quicinc.com, quic_hbandi@quicinc.com
References: <20261027115115.1822423-1-kumar.singh@oss.qualcomm.com>
 <20261112090231.134176-1-kumar.singh@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112090231.134176-1-kumar.singh@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfXyJzwOddZ8Ych
 VjiiXDumPZvp0QKIJpdOdZKlJUz9MpYrE6nMcWsPbuwsQhXwIGk1wOkUD1UcPpAto7ayrn8zWC+
 Rf6WTeTp2bAz7InHny9oLSvLL4/Hx6U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX/7uPJrDwRfLS
 A6vwdLaUJdagwdG1rsGLkeOxuD7IdGLSquAhEt1NxOi7NNxbz7iz+LHCfDdwVeQ98F5K34/aBNq
 F7gVwXX7pMl/PJ+DwEjaEp4xzetSuPfk4k6zuSBH9ZLUV23RzVWEF7DhnqkLg7hFRJrC9lmVw6M
 koCUm+SIJmw4lPWylz20OYLuxLRjJ6XjVwkfha9hIfngZC5/IKXoh9Sz0WevVfwBvpZHmVvHS5c
 Mc5h/RI9or7JAnOlMtXW/J7vJZo80Gn08ZgIccgyv/bdpdVFH68y/+4EWS25UmgG9PZmTXJ+bGS
 2esjB4cHXf/QV7pqBaMWOkjH0Z7l/wwudbGCkuAQ9X68/DDOePwgb4yuqY9UQfkmVzmR5hfMyJR
 62nt4xhTyyQ8LposwPCqyXAmDUBpEV6UEmKEbMGvqIWnaEnUAo9abnUUhaXOTWE5I1TI/txYHq7
 /K1Y4hoCSl6TOWoR5qA==
X-Proofpoint-GUID: J2uP-KRsuaPjuw0K2SkOvQcpAjUmA9__
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1fc7d1 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=qobCt1Wc9_zrrJ1eL-0A:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: J2uP-KRsuaPjuw0K2SkOvQcpAjUmA9__
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140042

On 11/12/26 10:02 AM, Kumar Anurag wrote:
> Add pinctrl states and VA macro routing for two additional digital
> microphones (DMIC4/DMIC5) that are present on the vision mezzanine
> add-on board, mirroring the dmic01/dmic23 pattern already used for
> the on-board microphones.
> 
> Signed-off-by: Kumar Anurag <kumar.singh@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
