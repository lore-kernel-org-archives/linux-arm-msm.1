Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504406;
	b=uxqnAkI4tLCpEtWZMXIR/auRSJa4JBx7N37OjHPN0XpKxhstKw2J1btE1K8l2vT/lwp2
	 Sulv7TMAtWn1kG5ZW5IRsaaytbbKasX0Fj74cNPjUR8pXalBn+CrcfdkIrOIqeculN8DA
	 TVMDZa8OcPzENqBTKuqEl74z7RTgSjwpjhVGXlQRMThd6QNwuTqPCNnamVgFVufH6N8o1
	 sxvbIolR2SPIl+l7pdkgMzkNX+HpS4zVshBQF7lia5w0SfUrMqoT7JOvbsUKcQvojz6f2
	 o+KMPZapExvjwTy8ndYqA75AT4gK0zsBwcEByiL4EV84CEznLj6ycW8t363wAhs1fPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504406;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GrRJ9Q6YDUNdEDQ5LTM/ho81yJxM4+KiyBqJJNjMTug=;
	b=YdpQgtnClu2Kq+X4oH8q1M8cVit1TfZDPcV26S+I75D9LAmJu/++HmJDDFztUzUTmO/s
	 G/8lfs2NEBjiI0k2b0Zl9QAfcHhwx/HcgV25K2zohu0WmFutYv2r8VV6Y4Dd3LvJJ2w/q
	 1zZDSvcK/ng7Y2FJTAqHalb5aQCe2bztpLmIa5InbrHeE524Rpsb0U51YQKnm5M0VtfI7
	 cBgPWqtJxlnfEnhcEfL9OV2Re8XVie7v+CIhI/sPWhGl9cR/jE1JwDHM0F42KX09UL+58
	 9NnshdSjeSWzR7h5bGPUwGnQUt4zFSnjjFnXJrB4gscRF1Y3xPzandVWBximTicJn7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="If/9RvMC";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b87rZgE+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A6EA606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A6EA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=If/9RvMC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b87rZgE+
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9NLX5173029
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:46:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GrRJ9Q6YDUNdEDQ5LTM/ho81yJxM4+KiyBqJJNjMTug=; b=If/9RvMCUknUio+T
	ZGbY3g8dysSDryquzpklHOM57XqsnI7KOAKsBau++2pRoodduMix6Q6RSKLQzczh
	N5lccgrlsOLIWzY65P/X989E7OX48s3uQtrdPQrzVyS8Nfx3HCo3LLKcT81cojwf
	rVQP3eFCoDujQ7EmgmcMkD++mMpDsKqLuy8smlFKBbM1J0SlkHwxuEWOe6mCQLOC
	cx6xOzXAK5D14JDcvGVLW/4qLmHIMxQZEePDGGzz9jPOrr/44+bCfR6cnBuWp6z3
	mA3OFZ8aT5lJRefJgxMpkVQkkTgFa01qyf3Rb9LMoSNYySAWpi1FKO6MRLK8C+OQ
	pbw0cw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2rs4c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:46:44 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-530cd3dff25so1498541cf.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504403; x=1798109203; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GrRJ9Q6YDUNdEDQ5LTM/ho81yJxM4+KiyBqJJNjMTug=;
        b=b87rZgE+lHbhtvZwed/2AmJImG7XrHllahw/QGdzWhuu4f5C+natCi2YgiO8fpHVwO
         oFJ6N8xZJ4H7RZerkXbxTNRUlZNBYUu/wk5t0YzTm05veIfZZW51G0h2aS48bcZIJQfN
         4f6/btTHu+BTP/9FKAkdDl3zfkGP17rCpkDwVzLzt5Dnp4XjUKYi3i0E5i/c4V1+oMeH
         eKD/kFMBR05m6HQEYQmYETBE17ZjeLKAdeBfZDxHn+8iIeNP9kuBivXcgKT2sKL2lGpN
         XN2xb3T0qOGrx8w3NK2u/Bwb26Wm76t7SCbBYDKt5vXjjkNaFGFLN/wQGhnSsHVvvEH1
         v1Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504403; x=1798109203;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GrRJ9Q6YDUNdEDQ5LTM/ho81yJxM4+KiyBqJJNjMTug=;
        b=XfFTgLNjhT3qdoV6XUYqlexuQlFs3d7FJu4zEmc6ySSB+pMsCdAKL0Yk/dfSJM0ED/
         nFlvhKd7lnMkATH3P3uuweT+FDmt9V33zrWO5WF9b47n8CeWCKibDK28YcFBfEptKcE6
         jO50kgfo6NJOHjBGIYZ8yKcAxIz5so+nuInUHwYsdQjSY5AIy0txaSvSX0FF+hR4rjwX
         dP7tk5iwyaEt4B+deA9X8+sdxJam+nIxPxaMGh1xOeu+5ZzjH2eJm+Bt4qwvtCrpS/8z
         iFCSgpWofZdQyxynljPIJlZ1ujY+fQ46bOY3GjH2gpppZaeMPJKjk+cqCxQUsjcV0dn7
         KvfQ==
X-Gm-Message-State: AB4q+uG44OoOWOIJ+LVUIixsINfjK0wl1BF/4sBCJAedJXe/nAc84oCD
	g4q6FQq22ZIog+snXUFDJMZX1fH8/4kOaFmLizQaYF+mVTJHIG+jBwusgH6TIzyXo3qldVK+89a
	DULMfOKcxYWBu5woOWoDk+pXHL8VxWAIiTeC9n0x9TU/oQ6jxN7iyLA60lApsf4IE1Dg3
X-Gm-Gg: AZFdTZdOeCLUilDVfoijz3RM3Xd66GjEe+hG26+gFWZfBO6YmJUc1jrjY+FTPQ3z6+a
	wbzg8VFTvOa93PebrWKQrdbZ2B80+P1/Z5W/Br5YoonmhSgtS2G1e7ZXjg4EQDtOh3GIQxaF/PB
	yDFH/kCEahyOACnpLH9y6/zbCjcYol59HxwnAvFvz+1BlLQ9gMz3L8A2v7gWZVBnWp/UBRsVBa8
	cNIqLuFnmAqRluvKZWauJIcadxdw9419KbrRSZX3A7scDPKqX7coV9WXCCz5w8+wbtT+AR5XDmS
	e49DAaYMK1zv5UczhrqBPtxS8GIbuz2KurcjUlEgTyFkGATegYWSqbYTFj4Ci4pfTlYcSnho+H4
	BP2YBnCZ7jeu4yL3cq4NmolQSCCxkyQpL5xkRI6OK2jpqiCf701gJ1k5CoiMVuF3gwLZ7MIeQss
	kIc8ry/Q==
X-Received: by 2002:a05:622a:8685:b0:560:370d:1426 with SMTP id d75a77b69052e-560509f83e0mr22400591cf.3.1797504403536;
        Thu, 17 Dec 2026 02:46:43 -0800 (PST)
X-Received: by 2002:a05:622a:8685:b0:560:370d:1426 with SMTP id d75a77b69052e-560509f83e0mr22400431cf.3.1797504403158;
        Thu, 17 Dec 2026 02:46:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef4e69sm161834766b.75.2026.12.17.02.46.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:46:42 -0800 (PST)
Message-ID: <f92cbd91-1da2-4e6a-8339-3bff01b54ccd@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:46:40 +0100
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
Subject: Re: [PATCH v4 07/10] arm64: dts: qcom: purwa: Add camss node
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-7-dd77cb623734@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-7-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 1vV7naLL9ZrPHJkgybkTUwajVaIZ4qxx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX6R8JBtS6qXsy
 5ANFB99ki3sFwXG/TaOD/VaQB5kNYkgR/TWEFp4AslCaB81RAXTKExIfCBpI0A5wrS8q0Ixiuv7
 FdLxRICZ0dyTfK5Jvfw6A/vTbdyHqYo=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b23bd94 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=tRKOQ3az7AahWm5HW2gA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX4p0uliepaIKZ
 0sumgtbSQv+XLG+HU8WQXMN8+ztTz4y2mANRUFuFORViD01YLN+GM5yUFvo+lyFPRlF3b2OLswW
 OiRW+khSfmargsQ6VD3nWLpQRwrQ94rKIN+nJvbWdpn86T9LQwUxbXkHoOD8frcaY/OVZUUWQBj
 0AS16TpJEz69SpGdIato029aKZQLvVvfYhY/mzzeGEZ88uPhDwhKoxWq1jqj4wILReBkDhfCHJo
 Fckd8ehtF58Aa/HNNPkY0OyUN/7H054emNiO/A7xx1XthPObVAydg1hKY3s6YjflqD9aVFo9gDP
 TR+Rto5Ae54T2HEVejv8zu6mdOMUd5FNAwmLPdNAhmItgqGJ595rb0CEMIxq16bMTM0mu4lv6DF
 /nNJGy70e3dDBxJSlzO4o4KuE3YILtz1DTazXyAeREtUTZeN0nQlWn7Mm0xUfsYi/B4f+Mq2rLR
 NgXaLDJIidg0b/l6gcA==
X-Proofpoint-GUID: 1vV7naLL9ZrPHJkgybkTUwajVaIZ4qxx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170042

On 12/8/26 11:23 AM, Wenmeng Liu wrote:
> Add node for the X1P42100 camera subsystem.
> 
> The X1P42100 CAMSS is a cut-down variant of the X1E80100 (Hamoa)
> CAMSS. Compared to X1E80100 it has:
> - 2 x CSIPHY (CSIPHY0 and CSIPHY4) instead of 4
> - 1 x IFE instead of 2
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/purwa.dtsi | 103 ++++++++++++++++++++++++++++++++++++
>  1 file changed, 103 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/purwa.dtsi b/arch/arm64/boot/dts/qcom/purwa.dtsi
> index 4348dd3d1dc5909ed16fc8963c2ecdf90f9f05a3..1f37512cef5cef0b1dd94350a42a11481e40cc89 100644
> --- a/arch/arm64/boot/dts/qcom/purwa.dtsi
> +++ b/arch/arm64/boot/dts/qcom/purwa.dtsi
> @@ -9,6 +9,9 @@
>  #include <dt-bindings/clock/qcom,x1p42100-videocc.h>
>  
>  /delete-node/ &bwmon_cluster0;
> +/delete-node/ &camss_csiphy1_in_port;
> +/delete-node/ &camss_csiphy2_in_port;
> +/delete-node/ &camss_csiphy4_in_port;

Deletes are recursive, this is unnecessary

[...]

Konrad
