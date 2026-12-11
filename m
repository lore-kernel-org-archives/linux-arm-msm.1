Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981984;
	b=VzAox/Y8/auXGjlbBLdLvWpCBhwvdMxZ1oBL+ttVec9muc794+t45qdyxF5o2CIwaZ1T
	 7LPKr9AXxtNgSqa+6A8Gs4cJxawt0OnitaEe59qwqwkCvCmH4BdPfL6d7j/qvPTcQIZjO
	 MxWCpX0L36X49TzUWMCFFycm4S+nJjVOo7Kw4YZG/O+2LewgiFcDuoKuqsc3zX1fLb1E+
	 RSwkykxRLi52VnZ4eZMVxCyRWN0mtVKq/1uRR3h/U202ynUM1Ov6CUXtyjf/jrx8P0Dtj
	 29BqmOidq2afaXhhxbSqNiiTDvkhB9KmXF+5WzZPF5FaP9l6cgWUgjt1i+bnIinSYMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981984;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1PZ1Z3n06YW+lUmBDQxzKJ6pz1wO8LcG1MZqfnMgAL8=;
	b=BEB2rNsl6MW1c53T0gcay7KIS5wyG+tGmXpmODgmf3cS4qStLVQ7H9vuzIo2SAzHtvN9
	 /LXrfFHnk+0MPvSQwX4YMRdRt/f1HqpehoDrNInx/umqTK0mrL/5O7mCSdW2YpMm0sJTx
	 T11bDQ60/sNPqWGZiUJ8OSTWapRCLhQEYHH1XxxnkUXbmXds7YG5nwc/9wMSOZP9M2BYd
	 fDyeieAQFfPjw557Otv/gfbQ+QuwtAkj+Wh8I2jwn2M8Du/ak+0V34TrVIZvwv8XP2D5A
	 JWgeb9psNr6jAAXhYpwnN9Os/y7RRdaKbB81q0mz4Ni+f34ploJ1wlL3RGUwjMf4wrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DUb7oxn8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kU2T7FOO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 099FD606A325
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:39:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 099FD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DUb7oxn8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kU2T7FOO
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p7E0130775
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:39:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1PZ1Z3n06YW+lUmBDQxzKJ6pz1wO8LcG1MZqfnMgAL8=; b=DUb7oxn8V9OSxrBl
	vEXmDhtoXNzASFb9YmhjFXgjalckIjGexDGp50nfvPFQDmlTb+2Nee85DvA2K3sx
	YFrQg2ORsajTOfFWTrpPJ8HvvOMpFymTPpyCC7BIaLaaRxy22xVjMAqOlCmL8yPQ
	7m3VAru8bDkjwRJebeVv2BDDSbG3XxqIzdGug/4L368RU9F6faHWhFB6MZ4vahvc
	pcK4hGjJmzAcZ4Z42OIr9pTdqCKL9svasfLCrf4qWJlFu4NIEsv5yxshu0+KfmQ5
	qmI12G9z65s64UMhKsHZYdHRELQsHT+piwCZ6K9DB6qIMPs1DzVD2MsbezCyUkfp
	dVohNQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8gq4v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:39:43 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a7401e7a7so16078285a.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 01:39:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796981982; x=1797586782; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1PZ1Z3n06YW+lUmBDQxzKJ6pz1wO8LcG1MZqfnMgAL8=;
        b=kU2T7FOOFiX3trD4dLv9YhQ4WDo9efplol2gi0BDeIQbcMOQHiC0zqyS6+z83WirgC
         rlVs1A/Ilbi2VQ6b752P9Wz30q0My+BzHIcg4DiJ99HJbEa182JVXXK33DhB+/z7ttgr
         vqnnKsufiGeAR7a2keV5kTIXg2bVjgvtxXIZS2XXSY7r2/qrB+G74QW1PGCxbyTOLuSn
         NtHXkjHXjxCo9TqY6K/K2UsMsUDBo++O5dbpGZm44z3CshzXWWS3Z6EJusOVrqMDseBx
         a7O8BzmkNAEjPAWz8R4RFFcMrRldzHZuMf2kD0dXH75qQei9NiOHG4wIhpKvIeSHQNyU
         InEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981982; x=1797586782;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1PZ1Z3n06YW+lUmBDQxzKJ6pz1wO8LcG1MZqfnMgAL8=;
        b=eU1xC+EMeo1Z9L510xp31yv7Nm7Dqm9UD3wKnairjgp8uZL3ATKxq4KB/LGF2VsGSI
         npimr47ihdT+IY5A2kxfkUkoXQERM6xVons05uRe0tJSlL/G/UFNzQIEAMIpKoTTnycX
         uKXExk9/AdHadQrCyj4zSJLgJZ+LfZrW7UMLKKkrqSfK7QJN6SmdXL1l/FlvyU9w27tA
         7GdfPGUCLOOIIC4n26VTRLFQ2n82rswZHE6WKmGQ0GBUWq+xWJQbRmjmKMDyE5hVVOEG
         E14Re1YWkCFGf2w887VZAegRadmj7hRlXkPA9QdjmG/8efGNfSQMJ9wwr5UcmzD7t8wv
         s+Ng==
X-Gm-Message-State: APuU4Z/XWmsphx9UX706giKxCVtks+vX1S4akRs94IpOkuzkIBEr+PNq
	hNvpoqpSmfq5qoqfYWvGe0macCauL8NjNHM7YozBaEDs2NhqM3cmWcmhc8ceP87aEVeIIP4wDbZ
	nJD8CCCvI/CB/W04JOIfBZN53s7n9dV7rrKREHSnIjubyYoDwT6y4MmbaMvs0/JLMupaM
X-Gm-Gg: AZFdTZcz9qZzrvxqpEAboIGatGCVuHTJcM4c7XF9o220tYiyfKpo6QNHaXmAdGHU4nY
	XZrV3yhGbWVJOQGvLvhk07r/xXbt2YZPa0Ma6pYRjGoN9qc4gGwhpn6fGyDu+MZSaBV7QQbrqzG
	xQZOwQOQXXoaDPK7gPsiFBQB2m9/crBi5xTGHosqpwRmGFpDSeWO0w+yamY6xPR52J1GeGHwSuJ
	K+/xpi0k7O3qSiJAnIKkPv2rIaAoZ8GclUUyPiVBKnTn4J8qkquVJLcMjZes4yZBAZH8OvZEfQs
	dhu6oIbUR2KqpDjtVipUiKvtct2mhOvTiwAtrUW/wgMvdfztxhmY53mrmy0LiJuq5c0VX6cDIAY
	CYcokAEGovkjXyYVKFWAlXvgSjIyv4juvTStCf7uoEwgMr6zb68IjNnHc4QQgVtJAHKvuBM4=
X-Received: by 2002:a05:620a:3992:b0:949:821d:98 with SMTP id af79cd13be357-94ae6de007bmr275552585a.4.1796981982262;
        Fri, 11 Dec 2026 01:39:42 -0800 (PST)
X-Received: by 2002:a05:620a:3992:b0:949:821d:98 with SMTP id af79cd13be357-94ae6de007bmr275549985a.4.1796981981767;
        Fri, 11 Dec 2026 01:39:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d094f9bcsm61336766b.13.2026.12.11.01.39.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:39:41 -0800 (PST)
Message-ID: <c12afc63-f3ca-49d5-af9a-1002904512f9@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:39:38 +0100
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
Subject: Re: [PATCH 2/2] phy: qcom: qusb2: Add charger detection support
To: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261111-shikra-qusb2-charger-det-v1-0-5a9d919c66b5@oss.qualcomm.com>
 <20261111-shikra-qusb2-charger-det-v1-2-5a9d919c66b5@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261111-shikra-qusb2-charger-det-v1-2-5a9d919c66b5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzOCBTYWx0ZWRfX43vrfC8LUaBv
 QMAJlkBTdcOZqBV9T9JwWNq9hBU5M2x88+/XpWpDd9MLgis2OVbGbgCeYn39XpyCUkFkYeJD/sH
 SSSwu3ABYX5eBwIT2uGplfExk9Awt9KV0yCnK4gxGlpMRQ5NAp4Ug4/CYFjznnScO5lQTfpSjvL
 PkKb4DXEEvtvThYL2JiCR81KHcbMfYVbSzUvmKw+QbYbZTgqMlH9SSz1WCxM2KsbOSLuoG09a5M
 VfAARrurfAtaYcGxz6u87o6UbMGqB9uZQ+zml3PBplN38Xx/0efxnzwMJmi1b4i5zshYZioBS7U
 ExRVBXQ1nvQwB0VIfxd8vxlVFlHUR+KOpopYsBKu1+1icB/On5C2h3JMWZ/xgv5E4iL82IZfeGQ
 arivaQamQvpeZQZrWHh0rda2HvhANwcAgXy7TSFd2NRPuSIC8dF3rlFj99HpC0Ntv/UMBrJd0sc
 PVMZYbZVUeTippoYeyA==
X-Proofpoint-ORIG-GUID: B7S1JieKq5RbrUsBMMPztlDANXEHd4Tt
X-Proofpoint-GUID: B7S1JieKq5RbrUsBMMPztlDANXEHd4Tt
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1bc4df cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=YkjW1BJgwhKH7OCeRfUA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzOCBTYWx0ZWRfX/L4QgA5ByNi5
 ZsnFLDo1xeh1vHr7Kj3ET+pikd5KzdLu3ztOYpDr1WoC+bmM4PqGHUirFthyt5TfOSQjLJHkVui
 B3c9HahFPBg7b87z8L9BghSbky6Aiko=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110038

On 11/11/26 6:31 PM, Krishna Kurapati wrote:
> QUSB2 Phy is capable of performing BC.1.2 Charger detection by controlling
> the dp/dm lines. On platforms where the PMIC isn't capable of performing
> charger detection, the responsibility is delegated to the phy.
> 
> On Shikra CQM/CQS platforms, the PM4125 relies on QUSB2 Phy to perform
> charger detection. As part of this, the following changes are being done:

[...]

> +static int qusb_phy_notify_charger(struct qusb2_phy *qphy,
> +					enum power_supply_usb_type charger_type)
> +{
> +	union power_supply_propval pval = {0};
> +
> +	if (!qphy->usb_psy) {
> +		qphy->usb_psy = power_supply_get_by_name("pm4125-charger");

Huge "no", this must be conveyed through DT by a phandle reference

Konrad
