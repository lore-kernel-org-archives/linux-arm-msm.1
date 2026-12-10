Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796876134;
	b=ztJVralmyhitJLfNB37AqmshYqfGVGnuLPzBs6uHjhRsr9YrBOcyimsy37vXIidp029d
	 Rw+WzkyRnjCx1tWm3X9yHvrR1AGW+TNJkNikUa+rs/KLKtLWiJrztvH38rPDIGZOit6dO
	 RjHxjimKxD84OjW/QHfYsM1UjMz23ods6dFyOMV7lBf42s/DNeAwzDfVn42JI7LwtFjBi
	 kidX0Q/n1pF5e+PemswDDsUSJctZyMKcGOpsaSKxx9LAqN0gQKb3PF2cK7uSe6Pme93PU
	 4+vo8qP1tAyqFvrKgva4ZWMxmsqtqKWwckve19u/paqtrnSbUrBRerxgv/T6X9c2PmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796876134;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=p/Fd8TeR1zYCoixhUnkZsilYFHq+vItGQj7nw3rkeoQ=;
	b=OzFVpRMnMnOtvuTqB7TDNVrX6jf6zGCUUcTDIj5Wr4q7rzGaK7Bp7RrpB4PrgFVH0j9W
	 od4Rt5Nf76PsUvxh+JA/Z5EWYBwSAgBNRhaeSI4Z47fLWlcWVIDOpZpPQ6ybC0oq1h59e
	 rIA9PSNg65/hHOhbHMOHmcXC2jfksII952i6TuYa8yClERFdDRSO5MUO9elaztkrmRQge
	 kkKn/DBEEKVzTm8pkvilkorTcOnoCtOabLKWIP0uaNV377nDrujhAaMtDZol7bBnSinuD
	 0x75mJcl0SNgUNyfIkyTNPUSk60z8MpjOkQdQw37yl21LhbQkQFKLYu0T4wLB/OxqQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m7ttXr3m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="V/EHD8yx";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC35606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 04:15:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AC35606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m7ttXr3m;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V/EHD8yx
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9MwEGv2750261
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 04:15:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=p/Fd8TeR1zYCoixhUnkZsilY
	FHq+vItGQj7nw3rkeoQ=; b=m7ttXr3muYFJXMq4+Ht2kzg3z7GKc5+iFx6Q2FaZ
	XNAj140NsbW2byDgWC7dHsnFKrfpARlGC4eMVrsJV1wmE9xfLVCrQqrmYhfwNgr/
	tzvdfWoNav4in0IY7C1HTBC8RWU/JY4CQ1PekB1a+2JXPHHpuO0jQ/tBcJkad3pP
	VqRqz6dSryHpS9ADP4Vg+uRqYfXTfVsSV3K/dWXcTKTWd6TpXfTTvkrVKM7LAFCM
	8RMeUg2OJbw3+BunopEoTliX+DWVe9FqXIS/ZGpRjKOaFiozknygmmLTY3zjrdrj
	XwxNUXm/KE9JE8sIiFE/VRJ2kZ5g8p0qtMpESl4Ys2WqNA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3baeps-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 04:15:33 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-375bac6bd21so720561eec.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 20:15:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796876133; x=1797480933; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p/Fd8TeR1zYCoixhUnkZsilYFHq+vItGQj7nw3rkeoQ=;
        b=V/EHD8yxcC3YaxFhwpGp+fsY48iQWAJhvA/ZU7svy4dE3H07F7FE+ny6/tymdB1sP7
         X1hGpZj2eeBjdxU7G1lZ897CL6ILGKgnpmaPBKXNAgRVdkRXAlLaFyWfMSd/Hwvdas/y
         9ipZsybY9FmC9eKLPC5yYfMnLYoeKe2ChMiJvPjPzt4ceiSZS3a7q/qO4qBZo1pnthCW
         FGj4hxOf66+XRbcNrZCNeuP1uMBWftqovsG1dvTHs+QMqwgm6Hr7pF/vI1AxqX1xfP7Q
         2jWoS2MLteMMFfAuC2Ya74hxO+sOq02WXLXR4hQX0/3lTHtHQhbxB7uq88kKSg8ybCn9
         z/0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796876133; x=1797480933;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p/Fd8TeR1zYCoixhUnkZsilYFHq+vItGQj7nw3rkeoQ=;
        b=fx0fmM5INq83X39MgbZn2fSrQ7eGsT+Q+WdpNoWJHxV/RsXJyUdlHKlrf33qYhoR/O
         v+sbHWEMJCudFA1Ib5dR2TuqlR6QB5+DJ2RP+ZzQHPOeJsPKJaKajIsjbAEW5RXnTiaZ
         BuMnW9aIT2xUrIcJ4eysh9/ipcyA9qq306sGwFfvf/JIqP79SX67vQxcHLGX791esJGk
         7BMCI7vYxUsshr49V16/MF22Z3fBB3wttjmwwpgO/Zkzp//joKaekWbW6SoOwbkM18Dn
         E0B71Ti5xDJ+anVqoMwMklj8l9cy+qGgbDgWsyvvDsnALeTN2sYkO1CCMmy1XVRlrUjl
         Fl4w==
X-Forwarded-Encrypted: i=1; AL+hErEsTh80Suo3V/1EppSvBBfP2G0tYqHOIJxTmuEn5jCwXDd1cJz3Qcq5r1zKTCFttWvv6ZwqUUld2tgt93Vi@vger.kernel.org
X-Gm-Message-State: AB4q+uFr22GauAix3Q0VHqaOPtOHA+1rOFlXt7OV0dVL2KNJTQ7PQwm4
	gXjZP0Nz32gt/niSGvl5/OUZIEYPTv+t1brVFO1skFrdnH86bYJRlqVB/0I+581VnErub5nuW8P
	GPxXrTZNccY+fyRGldG7dDlmXEJoGJkSu/ao3wlAfHZvr7I/rtHBHpEWXjLsopdK2rQRS
X-Gm-Gg: AZFdTZfTzZO5r/MlxUcVYZRpa4lAjaHI0WliMciXum854mj5jPbNYColBftWjxPhEes
	aJxHqOSQLqC1Qot5jQKy5fL5o8UDp5B/YsQqPzxc25jf8JKcHznHeKVPT4KwMcYMDXd6rnxF/Id
	k3tvBGjJQKGXwaiLxyuybVqjZIyy4VI4sDlqQ4irjpFzOlBtUfuPajxdb/aGv98bR1raqzkBtEx
	84H/S+Eie8623sKsYr3Qd6oSzjNcWYIbl0FN2geVNy87OMSf6/j5U3slF3JWuIpsVEPeDwapAba
	X05lbAsOTw5zLqnVjWp00L1dmTyRmolzB1rP2Y7O8/02b8FyWOpyd2uF8PCD+PUA3MxKov/yBDY
	cwJreeVGF0fPVDbbcS9WL7DIFkQsQwBuLHbbTZOyqJuk6tXVx2abs+DU4OELICQ5Yn2LeJo0Av3
	blps5+O8aOhDpt8hw=
X-Received: by 2002:a05:7300:2156:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-389ccaae262mr2194814eec.1.1796876132607;
        Wed, 09 Dec 2026 20:15:32 -0800 (PST)
X-Received: by 2002:a05:7300:2156:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-389ccaae262mr2194778eec.1.1796876132157;
        Wed, 09 Dec 2026 20:15:32 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef98e94sm12931727eec.20.2026.12.09.20.15.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:15:31 -0800 (PST)
Date: Thu, 10 Dec 2026 12:15:26 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jie Gan <jie.gan@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 0/2] arm64: dts: qcom: nord: add CoreSight debug nodes
Message-ID: <axonXupKl0RJrZD6@QCOM-aGQu4IUr3Y>
References: <20261210035442.762233-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210035442.762233-1-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxNiBTYWx0ZWRfXzNiUoEmkwHbx
 0rENRNfjV/Rv7DjIpFPMdoQkTzZcw+AhzckGXR3/WvsaeWnlcl4xMcV6h4zLGZyOpx/CDhJfGE9
 hM1MSEa4yC7g88YRESOy0pDlaoZX1HQ=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b1a2765 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=shW6mbnPEG-w9RCEA2UA:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: CgO1M43eM1ZcMUQR55QoF7JS7qSi8ILn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxNiBTYWx0ZWRfX6+viReV3tV7K
 eeuoHtt7XhaEUkCq08u3T51jtnLAwUD5BBx+1n9nmTRFFFSrUz+953MTpOVOOERQ3hINioxWPtd
 jOVV50dYX1V7F1teKgsZV+RBV2JEA7XC0Eul6fu5eThrpmY5F+vuWzFYiHtz9mTjpQxpsQ9GoWb
 GEMLnPLf2HLDZ9kAVfXOt8j8sr9JfqojGgOMFNVl6WGUlDSv1FKwT+ixku30lMUE+x4BsDsLbvb
 WNvTROdwn+ZLWCaTbrv8h9DhUIHtfusJmONWdrgbAnx3h3M+BYzbsVM0ZscdEKppDPh3msrE5/V
 us2ahHR8afg/6qYk6N6/zmAFgEHbJc6H+5qQkhA6mgfmclTwVpgOKUF1fF1cZNClyGiMBBlVMgX
 DIl8nlH9Iklg5qoa0MF3nszh7bzjFLMcEawKvRJW2aD2m2dSUp66x4Bfn1RLTBUc5XKzOFZFrt9
 DpxRWFUfLVgadwNW/pw==
X-Proofpoint-ORIG-GUID: CgO1M43eM1ZcMUQR55QoF7JS7qSi8ILn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100016

On Thu, Dec 10, 2026 at 11:54:37AM +0800, Shawn Guo wrote:
> This series adds the CoreSight trace topology for the Qualcomm Nord SoC.
> 
> Changes in v6:
> - Drop stray blank lines at the end of the DDR0-3 TN in-ports nodes.
> - Add nsp2_tpda, nsp2_funnel, nsp3_tpda and nsp3_funnel labels, so that
>   board DTS files can disable the NSP2/3 trace path on boards where
>   NSP2/3 are not available.
> - Link to v5: https://lore.kernel.org/all/20261209084023.534529-1-shengchao.guo@oss.qualcomm.com/

Damn! Disregard it as there is still something missing. Sorry!

Shawn
