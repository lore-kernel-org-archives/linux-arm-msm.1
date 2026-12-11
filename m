Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995799;
	b=q5HVxfX+6yzEhnf5Qmg8hrk8Tgz709qrg0RpjQNVQZ0epkYFVwndZSbIQKaio0Ym6syz
	 vRy6146/UT0azpaTq0vGdauSABTPGjta9lCMwEtxqA8QWvCyPhPe9ig29vAt5OlYvGg/4
	 q6HycJ23WXuUumXPx0N6+EZaOTkb1SRzOxUwQlfXxJGyQ5Cxv+8cYxhlFCv6LpqbCzbFk
	 6agrZ8g8QlS5nT/MIf8P6gOFNiGlfF4ag8capjC8dbVjpxNhc0FDCNNyhZyuWeKOl5I3r
	 cRl3HCn+25gBhbgwJtHKKfIC65iQNP/AABK8YtHNBCPaK79Kfm9GWWvx9I1u4IY6bXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995799;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zyZAtr1BFm0rZU+GhyhECV0ZnGrsycruWWerFcntfzI=;
	b=nW+nJEFP0lyzBHy1o7Q5XdreBTm1YnAWXV4sme8q+ZDAG86ezBDSNnl314YGq8V4KhQv
	 HuJ67LYaRMiBU+z0dO03H3DHeuLY+4VtqYYTGZU1LREF2OSfKggtTQFLwmpDh2J74ltH5
	 o9e7TP3riaHh8mdlShsInKgMJRCsuQaOU3AXfDFVb0uJkMSN0UrbjhlCmbmAyOReHHLvw
	 8C63iklkR6jUM1ZykJdbdJzbDgzI68SjMhqCLEZE8eynRIn0VJZuROwXhe9FxOPKBtDTJ
	 PFSAsI+YWwiuyMf7jzrGF8GqaMtnT0d+utW/zrFARehb3A9lbXGlPBv1P6gne0A+Cpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AcbfPpaE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aAx3r5Pb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D3C0606A329
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D3C0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AcbfPpaE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aAx3r5Pb
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qC8j3115225
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:29:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zyZAtr1BFm0rZU+GhyhECV0ZnGrsycruWWerFcntfzI=; b=AcbfPpaEyoS1yqj3
	prQLq+ejUKCJp0R62Fr9zT6S4P33A6htlN8rhGqge2/HgW9JVEBL6xLxYgQhhW/z
	+31L0N8COuaJ4ZYse6CBEocuuQnHJS/zgE2sbVE2oBEs853lcW1XT9RmTy6JXo06
	xmMjqZG093HxPAZLzko7iRP+YNQb2Elj4r0R3ksdE3OPZH57d/7u9Ji8E2gO5Mvw
	u/ztt2XrGlczpCf3+oKBC/ifY6wRdJmhhRXW5UT0UfV6Fb+JQvh6d0vbB9yQyjPO
	UV9IQgdXpP01ULfqD+6o1cROmoJuKuuzRfcS45bSgqsYkSALV+QL0O2DqJ7BeGgU
	9o/Scg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htk53r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:29:58 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53630cded29so3027681cf.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:29:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796995798; x=1797600598; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zyZAtr1BFm0rZU+GhyhECV0ZnGrsycruWWerFcntfzI=;
        b=aAx3r5Pb9A9B/ojW9+9aY4fhtqOQsmgXcieUY3/45E6UWrnmVtZ2Z04ZO2uGithyT3
         hDLLJOc6do+Q5VGKE/PNfcA9M8VwTl3W9je05RVVxN6na9leYKbzJEGWbHm+GzpB1BXJ
         5ZXYdE4LObE4cjzxLh1LGDu2PMP1cTXCQzYjjJ/lFhi+8XQ8WdbzFQA6TmEMNkIAtfsd
         Y5yL6xSJllWxZC6emD0i2RhxEYpXetwJ4zWsInCHJFuAMncWu1uMqngXlRFN1P42He5W
         SjM3K16SoCs7zl9PGr5HDO6wkScIVn43ksK8waB85J7NGo6H048+/GN0C/NkM4YRhIng
         2o5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796995798; x=1797600598;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zyZAtr1BFm0rZU+GhyhECV0ZnGrsycruWWerFcntfzI=;
        b=DnoZHNKB2kTsuyF9b5nWndVtAz4JvOm6VW1ufhQA9NRncqEOihGfK3AuVHVDDXPoiV
         PAYMQjJmiXu5bztJdxWQvCBDC9hMFUtoLeas8hC2pu6cyKuXVqSqu4aOPmoYdQ4fzufU
         fWrZ4OKAP5/6WoA6TuvK9vGcKHFmQdD9cAzYE+vwiHlxl/RAIwFkLGTmlTdWqwsw7Tp9
         oi9n99IdrJrXqU7qh7WJfsdbX2n0ztUB5EVO20Z3C7AxVwWmzeTez08snDBWQHBKN8VD
         UIPWCvtW1kOhbRq6oe/GzBUSUSYlH7IpQbBtLwg7BbBdggfSNrvBhn0z4xvKQoAVwYCZ
         Naww==
X-Forwarded-Encrypted: i=1; AL+hErECfwrlE49RGvrlwCjeCp6qQzuoORX1V0JAhrPSUt0Oc7NFIe/5DJsKB/zkRtJwIhjWwyhkagi6OW6+Wlc/@vger.kernel.org
X-Gm-Message-State: APuU4Z89CF5Q0/4DnPUSS1n8sOWpMjx3j9It/bBk2I7EQNmKzPcwRAYP
	qyFEj1BGumG7M1CdQhZ39MY3zFTyHC2AOD+mWC0KZErrI79R4NQq5J8CA2L0OGDuRGtVDZ4RVzr
	AIqmHGcsytTyBOdyVgMqULvW4EzEByoFQgUSyzxwBYwV3lftWomLcp2g/tFDB4beUC4aX
X-Gm-Gg: AZFdTZf/Z6tCJ7090WNG0N/IRRYeJzkVIZCkspNnmofE8Sn3MM2jERtX35jaJj/tqII
	EWjHNyX0PdfsaSoAeHZDGsGhNaJS4ymYR5Pa8jgcpyebFy3qQN+E4L7YUEpSZnKgtrk151qXW6k
	0dgkvp5G01hPH5O0o/2IkBx02QIYz1xSrMj0vFydnmJ8WilktRhb7jXBR2Nx5k4LnaK8QCKvI31
	jNxOYKanAEOMD1fKXroAInBidBviuZiEf8IeN643YnJE7ylYxeYeIUUJ5KkHG2LfyC5AWRI142l
	u2JFGcs5SVAM2UIpeL3yDZWyN+OV5wzrrIZ5cuJa7AYaTsEunI02rH+NlNf//28bh0uVl/tUA4v
	+Ek8HgJoKCbnCvciyH6DkiMqJoF5ECIjtk5I2hN6TKFMM1qaYn13Sx+wGdkoPf9C53LomDHo=
X-Received: by 2002:a05:622a:1f91:b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e9fcee4admr22002041cf.3.1796995797458;
        Fri, 11 Dec 2026 05:29:57 -0800 (PST)
X-Received: by 2002:a05:622a:1f91:b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e9fcee4admr22001451cf.3.1796995796828;
        Fri, 11 Dec 2026 05:29:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d098560bsm81336066b.43.2026.12.11.05.29.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:29:56 -0800 (PST)
Message-ID: <618094c4-34a7-4c46-8edf-8e3b7f8c9ebd@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:29:53 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: msm8916: Add mdp0-mem interconnect to
 mdss_mdp
To: Vladimir Bely <vlwwwwww@gmail.com>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Stephan Gerhold <stephan.gerhold@linaro.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261128235912.978710-1-vlwwwwww@gmail.com>
 <179633666754.709212.4451234231315578019.b4-ty@b4>
 <20261203230657.484573-1-vlwwwwww@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203230657.484573-1-vlwwwwww@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MyBTYWx0ZWRfX8e2OYKSnfPY0
 ayWVJmxokOea5XLH2DGdwQINOfUOT378tyTp7seXuqbPUkaasSYnWbt80HOo/et+Lci/ZScUeq5
 f3/nMrVD26t/JJsPzlGFDs1WM08u8Xt0/Gvh0Faskh7YPmSLwJZqBhHyz/qqdZjCbvuK2NruVMp
 wDzVKWqUahqloPxDH+A4fR26sZ5xd6LeM7Xd2ybyVMkuHXEEUSUNsohOlWhRHcakvgZWnE6ZROG
 ElxyY4k9jVtMfBmhOkjTNOwjs9UGx20GL4WayRDH6pdlYs1eQXb4gNJHaYmvkLdj92p8uEir8l8
 8PI0xn54IsB2m44Yq3OYDmUGdwVgHQ1glrYjPmwLOvIuPQ7/6RP0Q26y/V/k+bcLmZmcweVkaN6
 yI9OeDINGLbksQII7wwLBlebCcctPnXegMcu34dzYztZ9nrfSAFxko08SGPqIH9+FLT51oCuRRs
 3w3G40wfULHEY+OoDRw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MyBTYWx0ZWRfX7vhMxwlZixsZ
 bvocPrTe7YT2BtOmLL9StSTQyhtbzS+9LBJ453Hyu8jbMkgtLWP6r6wx79s1Nj4POJgZXK4+0xm
 8rkm2N3LlmtKWmeqMEUc/E3eFVdF39M=
X-Proofpoint-ORIG-GUID: 31CTnAWxaBeMerYlLED-nUUfmxg6-omD
X-Proofpoint-GUID: 31CTnAWxaBeMerYlLED-nUUfmxg6-omD
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1bfad6 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=tnRw-vYIpo9gNyT9X2MA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110053

On 12/4/26 12:06 AM, Vladimir Bely wrote:
> On Thu, Dec 03, 2026 at 04:24:30PM -0600, Bjorn Andersson wrote:
>> Applied, thanks!
>>
>> [1/1] arm64: dts: qcom: msm8916: Add mdp0-mem interconnect to mdss_mdp
>>       commit: 4b8b733f3b2d999cd5f90d817c11f33725796a8a
> 
> Hi Bjorn,
> 
> Please drop this commit for now -- Stephan raised a valid concern
> earlier in this thread.
> 
> I re-tested on SM-A300F without mdp0-mem and couldn't reproduce the
> underruns, so the original issue was most likely fixed by another change
> we made around the same time. Looking at other msm89xx platforms, none
> of them wire up a single consumer on its own either.
> 
> As Stephan pointed out, adding just mdp0-mem without the remaining
> consumers and sync_state() doesn't help and only complicates DT ABI, so
> it makes sense to hold off on this until full interconnect support is
> ready for msm8916.

Instead of dropping this, let's wire up all the missing interconnects.
Since you have a device in hand, that should be fairly painless!

Konrad
