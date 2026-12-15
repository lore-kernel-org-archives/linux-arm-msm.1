Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321031;
	b=N8UEdeXv4nJsJmmBAYaXlOGX+dnOyqJWBtKI5Bov2jiBdzuUVbZKInfd9d2Qxf33zv4S
	 DKwvt81OS8FNDSyGmdOE2+MfnhO05WB6LlxLhuHyQeqVQBDGY7Na5Nrp0ydw0axAC0JFF
	 IHULMV1Urj+T8JAU2D0QwmZWhbrlElCu6+xR2Jx1yVJIxzhx8xvj7zpqhgVFyQXYRQ316
	 fdw80cnMqN+7Lvi71xj81p+ZsouE+P8PhBiFoF3F/oo4T8UHf+yDA4y8RdRTZOB0Iq//Z
	 yPlRbrmEbAWh1rP9yvs4/T1BwOiZrhQiA38bnkg+km5anjRU3nDiDAX3KMgt77/PUnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321031;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1RMnYOYmXkKNmPsTCCquoVk3JMc/yycd5e8qovA4jdA=;
	b=aXPVmy3ubZ2W2l6mlZxixBX//CPsE9BSj/1sJy8R2f/MYQy27svrtG4Ml0NhFrvIK5w3
	 Gx2qU8uLx+BNIaOe7GtUm8Hnr1Qiw9tzD4D52a/zSoKyuUTwBSNgMttQOOS4tSNaIbYt2
	 +QqRQdgy1Ljle/eEHWcPIbAoet7QT7TpQeB7C07YU1l54PbeewfutR44KXUALOtuyOnae
	 mUL8ew75AbMJdbuRh2ipch/q4TyFREDoqB4yDDTL6G+rTSKHzk5IpOKxGuKBAlil2QiME
	 BM/ywyjEkkcnvA6wtHytvF6SMlT3ZNmtMY0x795zkvyzrBgUeuw3mssmAdW+X0wfOgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c1LA40JR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iVuynZmE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99AD5606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99AD5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c1LA40JR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iVuynZmE
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF4ts1B1465320
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:50:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1RMnYOYmXkKNmPsTCCquoVk3JMc/yycd5e8qovA4jdA=; b=c1LA40JRv6p1HYvU
	UcsUf3gK8kbcfMz7rtRGzjd5tsQI2vtTLf7KyNJYcwOX5U2XMYyM4vr9BvxeI0x5
	ci7tTDMqBIA6cpEEBPfADjGy59Y4K0qMrg3MWUarVcURLBNtGXZ5v/empb6XnKgz
	H353mtYjGCNZnqEkCj7C6MGl6mq1ZBL+mqUPekFqjTElLC8XOH3bv7MunQ57iQ9q
	fsyY3wICiFgls8qtgFlnctiNQ0TeDr/woK0yTB3o/uRaxr2w1YePmIEzmEB00jQ6
	NyFRobNarAE8FvHKIPjcO/F/m2/1IZz3g/ToYPtswyEcqZBW4I8k9vkJ/8WJ86eq
	wFf5rg==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy40kf0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:50:29 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd60e4e8bc3so383124a12.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 23:50:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797321029; x=1797925829; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1RMnYOYmXkKNmPsTCCquoVk3JMc/yycd5e8qovA4jdA=;
        b=iVuynZmEd9lTe/rEWnPdoLB/ey/tsEaIqARKd0Q4lsC7/ULSRcq+NiHfvVkJf5LsK9
         n6MQkI5dmBmYNNkAqklifZKOiaul4oe83O0Sv5nFdGxtxukkPbLxvqk2qHKWkygQJtxe
         ATzFEheQnp3yLYyBUhK56/bACInDgLWvAIpwJM7tgLLdcutcOgJcq+VjaETisYR8NKlM
         oRbS1a+7YlNYbhOI0Ohav1Ch8J3sMBc6NZyeYI0ya2SrHz6zAAMEvUIKYwMmO10C5jvd
         33AXJ4/1TBIxGLOtTMKR5B7mDmy6W/+G/wT3Tl3d45CY2P7bI4HPQ+BrJ9KMJx17dWSY
         +v7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321029; x=1797925829;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1RMnYOYmXkKNmPsTCCquoVk3JMc/yycd5e8qovA4jdA=;
        b=v9ECjUe5XyDtp6t4aPCuH+aXqhju3+e4DWW1bQ1KAdWaMFhEOS2QXAib8Uv9+4xPyw
         IQhX0ZApebjmbovijDdvQB1l3S79WiQTAaZ6Fw4yWCUAVrHJwZRs6IRG1Y6ZnjzYj59n
         XhkBeeAuI8XRHm7/Ix0chqI17xway+IltM98afHow8Fro7FbDFVGzJUuj4XMmZb/PcEs
         flnkBraH4PwipyCpH/s3KeidnN07w40fAtjNs59lHNI7CNRURcapyM9TEo2zhAsIgoRu
         VFh912Hp9a+tK4FHzJt4pVobxKmbGDNgtLNE82azY6DIf3LgvlQj3lxRIsU/Pj+jFkx0
         AUXA==
X-Forwarded-Encrypted: i=1; AL+hErFaAwOHA4kJo+y2FKypsZYYvuHPGhWJJONbRTeMpWsCN75wWhTlX0Be31DyWZyrKlo7kbBO9Tg7S9OwA8nh@vger.kernel.org
X-Gm-Message-State: AB4q+uEqHRYs1wmJdg0cviSnASb8RIIGVKWWlZPRsZK5wu2bnSQEegT1
	TKR15AJ0h9cVa7rPXN1tr09LRpTAuedj5HidJkpewh8atFFaRV7e584vQAk70XXpHygt4FAKzO7
	6/VN+quR2CcT2IDHEyvAE7ujcSB8Fl5I0k1osJon2DPDP0dk9EALe2L3QZVSoknc1h/hw
X-Gm-Gg: AZFdTZdd1+H+bTkeJy87D9LOUoWmrxbb5FiuJM0MpQBNwboQFtKecB6Uyb7jVONXmZ5
	ayoGMPehU5+6aZ5qlSel7DAYwqcwiPQa0ONRwpNp2gHdvPlcu/fHFA2BFOAesglKKGbGZ5n6xEB
	oTkTvAN19BuYHardZuqLWGy1xSepYCzpatvncyRhEOZLCg5LF4DOF3dAdogGjW/Mcyqbbkr9ec0
	yOVFq4M43r08bh6yELokEfe0c9ptRmuog6dadv6hjdLQdEtBAL3B2b4vS++DaV7jaKL15y+Q9UI
	5VHMJYPoICVuFhwHfLE2qsl8VM2TkF+JRwJ7BbKmIVqR71J38pLAxyAdWOGd5om2a3PhUJKFdZ8
	26v7tERpMJDz4LpQHRv+bhX0iOlZROjKK/aw3oRfJbu4bGPHyF2RaUQpUzJF0t7ubo6ObJpbAwy
	SudzuW7TSdK+zT
X-Received: by 2002:a17:90a:d00c:b0:3b5:7d1d:883d with SMTP id 98e67ed59e1d1-3b8ea02ca79mr6580747a91.39.1797321029029;
        Mon, 14 Dec 2026 23:50:29 -0800 (PST)
X-Received: by 2002:a17:90a:d00c:b0:3b5:7d1d:883d with SMTP id 98e67ed59e1d1-3b8ea02ca79mr6580738a91.39.1797321028523;
        Mon, 14 Dec 2026 23:50:28 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93074d5e0sm1743849a91.2.2026.12.14.23.50.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:50:28 -0800 (PST)
Message-ID: <176dabd5-271f-414b-93be-df534305101d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:20:24 +0530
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
Subject: Re: [PATCH 11/14] arm64: dts: qcom: sdm660: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-12-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-12-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b20f145 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: agx6PBt-j_SEaLlxOndVcGaoEBcNTQ8G
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfXykgMHE5Solu+
 CdcC73j156qAvOb/uViB6PLg/YAjaXgR2BTECp3JBUQr7eeVtp5o1BbjLaBJxQFI9inyUdGDHbI
 Q1Wqo5IpHTF8+kWnw03Wm2U2si9/HHz8vqviOuLdOtNMzHckKybwD+X1UwullNKswmY/jZc6zNN
 1vX729Ny7EJhQpko5PTHEVZd6hcSDswDBVXhQpHQ2eJ6uCVNapw257nea4E7E7J4V2dX35j1c6q
 wsEtiUyIiqcE4ds30LLDcTNk8hjI8tE+HbRDA5bM+FJJfDJy7jjmsjZcXyu26WPSbkhjGXYqPqJ
 XwVZCNjeMkaIT0pPTXxvWehVSCYSZcAtEYGveiCXIt8k3oLjuB7QoMjLGGZlzlXfk+rhPvVRj+K
 7QpcthFjqhTL0IdmJxfr5zcl32LF/015j1gXZ8osQh3vFbOJqgkaxzpUfxp7lC+TsCpFu8JBAUE
 yKjgP8oERnFUtvIOPYg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX5RRgUxd2XLpC
 C23MRlOnVh8OmrwVequSgEx31SmxMovnucFMXFZjW0bllbDeQwMzoXtz3dDYqDXv/hX8PnO8uQ0
 5Tf9kJolfA6z71glPqm8VsLv4YnX3Is=
X-Proofpoint-GUID: agx6PBt-j_SEaLlxOndVcGaoEBcNTQ8G
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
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
> Fixes: 708ab9d3bc5b ("arm64: dts: qcom: sdm660: set cdsp compute-cbs' regs properly")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
