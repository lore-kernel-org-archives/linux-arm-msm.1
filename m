Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321057;
	b=X6eExzTNHZMEyWC7HqoriPNThv7eFH45WhSdAO+MOPoLlHu+8webyHPbObngLL0VR3go
	 AMNFrepAR3HUEcnoe9iIOg5MLv2KwVZMjZ6EGIfYWbZLUk7ME4FYFWl17AZUFzvt4RnQR
	 5g91NmaunU/hKVlgKrIXHniaQo+BKfTEQmkRN/sV4PTCBtZs4IzdrJoUo15nAesuQ2PQg
	 uVWEZC+aQjYLkx0fWE2RGUBGjVTxCSZEmzSmt2ZHIOpxNmiU8b/wK8Anmlt1mPyLvl+Oh
	 zU4qqZqAsROKhnR8X2Vc4ca8IKxPrijz+ES12V3THVM90Ai0d5yM/pzTPzPNna2NgYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321057;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nzg3TvwAQd42gQ3mN206mIlXmYMIXTM3+07zHYxDHhE=;
	b=1BGJSc0ofmeDgRRIBw6R0tSC7lhl7+CaY1Yvv5jQqJKivvSaxyTv2FlQ5nvwq2eF3Ol2
	 ByhB6GOiIPqg2Bkj28JCisVI8DSi6kfYLchhYDZtGmCUfUZm01Uijz1/qYptcAeBwnNAE
	 C5V18SLQ4mfZFcADJ1csRZdyUka+/5IVaF+X0TQA7vBMA41RKPKeeAd5TKT37ZvGjVage
	 b4e2Z+Lnsw+OXlwtycMLWilw3tNa8gL7xJBNuwHdccNWtWe3y/PJP6CkCgCM9or+FAbcL
	 uZ/qZ/diqGqrsqJUuQrXequZjOGMHYqcP8VzdChB24nOrEtyxnr0sES6aw0fKV52mxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rg4zDYkB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ahnsuhPw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8165B606A324
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:50:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8165B606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rg4zDYkB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ahnsuhPw
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U10t2433713
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:50:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nzg3TvwAQd42gQ3mN206mIlXmYMIXTM3+07zHYxDHhE=; b=Rg4zDYkBoN4dHoGk
	oDzncyR5MYQXscGzl69UVGplkmP2UfDeOGvXGQ0TgdYHGf09qx+x74RpcmbrN4Q4
	9WsSmo+lwj49dai0wPPZcbVaEvC7geg+Hg3aOITiC84C62pyKDsPZDpYagW0TKaS
	8JgotTE4nRVjGSaD05FTLMIRj1KIFb0QYemNjzfhc8objKxlJxmZSZhxfMckAm5p
	boYH9EyU9dPacTV2G6h6Jc//zXdibGitg+D8Y+3GgcGoUQYEdXnZqN8c/d0JRGCS
	I1xFIpnzSHViDpc5rkhOBJ6xF2244QNqpKTqwYDQKNxVKoa9ekERjC3l9sJqKsO6
	XCEinw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e02mh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:50:56 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b45655b428so703896a91.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 23:50:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797321056; x=1797925856; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nzg3TvwAQd42gQ3mN206mIlXmYMIXTM3+07zHYxDHhE=;
        b=ahnsuhPwdkLopoP0Bx8sZJUcMxgbeB8Ls4IIaV6PAzkXM7nV1CyBgJIzTU8HrDaabx
         TMaCUIj9UaSHJYgu87Ze8LbA0xYa9lQ/iUg9+qQD0dgl2syo8jQY8Gz92Xr13bQwi9eT
         nmQBqeRXleF5lvVGBufcesH+tEMP/sAPMWaA9NPvqxGc7T8SO8wOOmMWQDWmjgt+nJ2E
         ZHx67TuwZmwDZaw5OoaImyD+rJzRhOjFZReLWvt+4zfifm4hj4wQj8GlKS92fMf4UeDH
         rDNoRA6IPXhZ+4vW3lQ4Nj3go5TVx9X4h2hV0oEB+w18TslPdNnrO0JmynqmHIsBGgWw
         anMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321056; x=1797925856;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nzg3TvwAQd42gQ3mN206mIlXmYMIXTM3+07zHYxDHhE=;
        b=ZLMOq/cn32I8YUDdHqpIvqPyVukXbm9dFT+/QxBmOgiNSB3MfaTbkTRoX+Me0BeLD8
         RWL3WK7N/NoRCh8sRhxMk/r0B4nSn054o1CVKgILhWJ1vO72LTBiHr5dWBlSuFhvR+7N
         fDcTNzNEOZoZyaqzveTTGxbxgAsNBSC0RuiAaInWIsNjZO31DoLiR18logE31aPimNSp
         5WLjusa2EiaLtHBkr4B8N1PRBQmzb/TkB9I3YfAvI7VyIOBVlLpSR4WX/QTPH3XaT+mj
         F/tb+xxHlQfJ28Lf1MGT3I0poNFAoDIHBck6BUysPPE9750icTlM229Fzehm78Gk/64V
         sn5w==
X-Forwarded-Encrypted: i=1; AL+hErGgcDP05TFi4g4TWwkt5AbGlvCDLYiQbSIXLkHzjAdmRYugktKPfI4O3HPEMqt+LdAyawCuDlFmAj3+p3YN@vger.kernel.org
X-Gm-Message-State: AB4q+uFLNjO+CdXgPo70nwX9AeiKH5g5JH/8LnR4f9JlAqLlT3ZBcxVC
	rWqO20Ik0oAmatck1L/UX/b0Qhz3lMGZFAkFBc550Uo4wGM3EW1E0UeHxHydQgOP6mRQDUQxjrh
	3ndmGKzmQHXxlIEb6R/PyJ9yYFSHW8DjNYCnPs/qQrTmDpMNJ8fu00/JPUaVqv7kKkiul
X-Gm-Gg: AZFdTZc2WQu/766opIe4JYjQ5KaZpyqV59HFmoBUaAf3bSa6JgMSWq/aZscoCsLuRoA
	yc/EyDjLTx0zOq7uV4YLCeEMywT/lZb+0V8/0qimKX98PZTMHzgWID/92ZL0MokNejL4+Jsu9A2
	EAS/kqgkLIrDNQ0EgJlt4v8WMUdD/Iscbm44QmiUOpqLuI92xxaIZN4EeVjmkRWNNuWODPxwXWN
	1PJhOScSBbuKhapfRloLYIVirLkKNGLz3M4i2te3e8ARhNmQvQMPVWOscDaDm9+KUp9zkvKjbC0
	Q+TtPsoz+1jdz01PuIDJ6Hn9y5nwjzH7Vg0IBIwwHz9fOjkxBwMjIb7sWpeK/p1nm/8XKn3GNj/
	ubnwFIyRrRJEmaNBdvYGEGv4t6OExGLqmBQ6tHBDZlengmUjrsBGCx3sVk5+Bm7xKvV2IJrnqR3
	7lbMA8kmJbQLOG
X-Received: by 2002:a17:90b:37c6:b0:3b3:ec88:72a6 with SMTP id 98e67ed59e1d1-3b8e9d2be7fmr7161828a91.3.1797321056062;
        Mon, 14 Dec 2026 23:50:56 -0800 (PST)
X-Received: by 2002:a17:90b:37c6:b0:3b3:ec88:72a6 with SMTP id 98e67ed59e1d1-3b8e9d2be7fmr7161803a91.3.1797321055569;
        Mon, 14 Dec 2026 23:50:55 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc421227sm13532789a91.3.2026.12.14.23.50.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:50:55 -0800 (PST)
Message-ID: <989149d7-958c-46aa-8a49-df97463f08da@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:20:52 +0530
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
Subject: Re: [PATCH 13/14] arm64: dts: qcom: sm8750: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-14-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-14-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX2tFl7CEnm4kX
 x/prqpR3/MuuMzrOqfZUDCiAdwH1hiL2ujsb5gKdKzqnXCUepgjf4qblxec3CbTD0lbMpympfUP
 HTL3CpEOm5FhHaoC2AwlAN5pWPm43hU=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b20f160 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: vqVAHI3L8VtwFNnkrXSQb0BG1YCZxzuO
X-Proofpoint-GUID: vqVAHI3L8VtwFNnkrXSQb0BG1YCZxzuO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX6vDITAZCuiVp
 EJT3HlUcsrICTQ5BhuC7dhTt43+wQqHn0CEg+46bOUVKWv5VH0cUM1+Gg9oSyZtMxbYPXbV+jo9
 X/TaQ7T4gyAXDv8z7hhzxSb3swln8CXvRRYHm8kxmCO07Vgc3ypDnrGLxd5JnHtJlpLmR+yYX8+
 kKc6CXfCO8WprsnkTZTEpoEIgQTqBCLw6LzBthYIDIf2z4JSrhwqmnwVQev9CknnS/PRF0Cm37M
 4GCnEDpG3r9bxLJN0gbTt0ZKcKRh+MSPeWKWojHVjZ9E1gsEur0VGBX+8u2cJS0euq5P53AgGRk
 KMm4V0mCyJpeqe51VhBueGkrJPNU63LAqcjLkKtSNDFep/txCQ6lnYCpAUMY48sdL6mIm4WKOG5
 8YpVW4kbR/67SsFDCH3uLnj/rSZzVSl/IhAgSfsA6YqZQQ28/TC+AVQRewHV6HMvudjQWN+9FhD
 TTONXRv5f/+l5WK4FPA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150030

On 13-12-2026 13:24, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: 58471055ae76 ("arm64: dts: qcom: sm8750: Add CDSP")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
