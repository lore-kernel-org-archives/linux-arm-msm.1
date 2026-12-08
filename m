Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760195;
	b=G8pKThnWMZ+p+rI7hkDZCHetQ4mny63nEfyst1KrYrQ08U/FEQyDHnQm2PkUjjfFqALH
	 pD54AnwoPgs9JGUW7Pq9jJbbywZLnNEm28057ztfCLrn2AqZA8Hh13x+4GVCiLpbOUDAV
	 Ys8R2BEF4EgTi1DNoMPsrdPlC9YeihVzixkox8qO0LB0fLB/MWtoGi/fEWX/kXJH8HbIU
	 qSshtWf8HbvMw2g6FqnzS5ofIskLSYM+fz8rgIW699vyQTNRpUGRM+iS/sFw3zfXnR+gg
	 S0QeM0VmSH+viOXBYu4rF2sTuZINtoBtpBL6HHNK3+/bI/ShMt6AAId5QqsmQqBZByQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760195;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yOg0zTXZn3z5BjwuhDH0DFipL7YCDyST1iKoqzqn8+Y=;
	b=3T2NkAnCEV+WK5ofOXAfMO4satYmBAgmP1L/yWvVwFD3in6xPI+W+urUa8B3Pu1GxhBL
	 VChJenT0U4Jx0DPBusNCMZMmA+vRsqS0KNdLjNiDtFTbZ9ait9qJ4GffNgalmxmnrAt3r
	 JF8RNCLxJqyqw6a7MdZ3vJ9wJxxbagebWX9VNPXSkpWX4U3uiZH/t6osDc7X38xC1Cjwx
	 CY4jOwjLM/jtbq8L5HOn2fzhvPt8+cZHLZXZ3WEJ/lCt175F2YI3WV0n2eoervF3NNxRp
	 0dDSEZyHCmQWI16W2ObM/7hJ3n7z1e4CjhX0UBfeVa7mkfUyK5+wLDQX7W9voiAbLIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LIa85zIS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bQlK5hvF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B10606A339
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 20:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92B10606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LIa85zIS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bQlK5hvF
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8IqWp0145513
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 20:03:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=yOg0zTXZn3z
	5BjwuhDH0DFipL7YCDyST1iKoqzqn8+Y=; b=LIa85zISa681w12jbz717GjF6mZ
	sqzPcp1fIIRiWm0cGKSm8jI8VBDliwlYXvp4RWTrKPO2sssRPld2Zha380ov/hDZ
	oq1OrSS3MVkOmoaADc4VjhBWQiG3WZIxkANjWBYbFN5dz9vqEBnHKcub7xtU6UPO
	mqxhNNcD9VNobhAC9sAj1yKpBfeW8fwG8S2rP7bqG7Lxk6hJNMjDZ1kXLEqGswBf
	eOVj+39cVjot8rWYJ54Xy7JXVEnzL/cOmP0ZXqW7fEsSkkfQLlli/1M0akNTVUBG
	2Hupt3Kh35IkAAIOKdeID/CAhbS69aySR+VEh8BdwGa5kEjnuhwDopNaLAw==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3nauu4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 20:03:13 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdd4dafdcf3so95842a12.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 12:03:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796760192; x=1797364992; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yOg0zTXZn3z5BjwuhDH0DFipL7YCDyST1iKoqzqn8+Y=;
        b=bQlK5hvF78OMkrXEoM2BhavhZCQqrfMJT4+jL6Jg05CgosZ4YtuA19fURlHQv5lhek
         FyqIZSSQocvIsT3nx3bUmoIdzL1K4gBixyVxGycvh5sgI3stUNuvWqddkcBAUfeiYyb/
         youyIacrGkarpyEGI4J0+sl5nS79/EBNki6GHlb0rDMKm445RS8aOWMind8bII4p3Ts+
         VvlAtFpEZr560oObiLLZwBhUHqxx0mp6Kqul2wZwKT1EgXi/3Jv6f3ePl/bZ9EXF2Twi
         eP3Zd02bbRujQ4gBG5O+27gk2Wo1uC93u1nwIgk70SZlPqycS90tq+e81k+7blUJtfth
         4bxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796760192; x=1797364992;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yOg0zTXZn3z5BjwuhDH0DFipL7YCDyST1iKoqzqn8+Y=;
        b=YUsc1vFIhnwXlvYaMep1GJntBz09K5GDxEDlNtC/P+W778ISpEv4hY2B+DycNcj8kY
         f2G4r8gFQLuUeaAPgIW6AjiKUyQE0XM1HVYFiv2tNwH3YiSO8ER89DecOLoDXLWs4Qcz
         q4MP2aiFRfxcovmmvO+Q0dLcIdOdoY86Z9RfyYXuNZ21b/sWXUC2p2MoT45dxB6Il5Wp
         kHOx2DwKarefDkrqnXzEppLN+r+saITm8RgqQYSCR8RMRq+x4kGhSGaN7ifOsk5iA9rE
         VJ/WgZePWaAEhD35ASDAGCe8H2EwTf4IMFZ8Ra1D6u0oCufpryvfiDbrd1LOGVM2SRwd
         shvw==
X-Forwarded-Encrypted: i=1; AL+hErH2yIG0Xekd64F8BuJ+UC8jw9F2sKVSP2hxUPJUN2M00KHtAwjv5wibKFuM7pRCoGeHbEYpKBqO4iwLB+cO@vger.kernel.org
X-Gm-Message-State: APuU4Z+zCHGWjwFQwh7K5rdXBD+rO/gccGLq2rugVCOfxMzc2dnytn0+
	wzumAPRWCjtnqieAZoVDNJl10LI6wGk4BRGe22ElcceHtzIs3WAFJW+km2G5zanOOVOAaPCC6HT
	L4f2M7zUDZKf9YUaVCpSZPkd1whgCdsnrQoJ9AUiIVmzDxl3uwbd3M1HbjFaYB7HOU5h8
X-Gm-Gg: AZFdTZemb/CA8hnenQ91yacEFoNOnB1guWsm2bRBhokSALPb1MMGdecSVRKwcC+3T6w
	P0ZWx4jFK3evQPeCQmWlGfJmQihQK0+e07YLcGFfj74SdVcGzUMZse1ZuvVL9fbfxNV8mye8XXi
	SYzHyZHyTkDUD57DwIxgqFLWWL3T9gnWEj5hi0Y79GBLYItPl8Uds/7bYXqxD+AFSTRabN5YHYD
	zHtZ3giQe7KCaUO0Gg1RIdn2wtp31YqkKxFP7i2Wns9yQFvM6VbERQebEHjPUJ1v8ezmsw8743W
	8mz6xeBGVB9QDVi19Q8sFu+gk1XZVF3T5PRvTzNBF3LqfM2CJPkwIaC9dIChiQdT9sVsFVoseyZ
	Jq1Dld2OgsbpZ/t+zWde7Y2YwypzaMEOXaaZJUU3f2ehSE2FrMxiEPReC7onPwIs5iakpg/HKJa
	rS8TSucsPL0Vvo4UHYqtemn1CZ9xWDNl3Wto8c8wKWKzR96mpQKTlWuZU=
X-Received: by 2002:a05:6a21:103:b0:3f0:9b9f:f29a with SMTP id adf61e73a8af0-41c56ca4c45mr391992637.2.1796760192310;
        Tue, 08 Dec 2026 12:03:12 -0800 (PST)
X-Received: by 2002:a05:6a21:103:b0:3f0:9b9f:f29a with SMTP id adf61e73a8af0-41c56ca4c45mr391949637.2.1796760191816;
        Tue, 08 Dec 2026 12:03:11 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17474d865sm108749a12.24.2026.12.08.12.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 12:03:11 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2] dt-bindings: interrupt-controller: qcom,pdc: Document Seca PDC
Date: Wed,  9 Dec 2026 01:33:01 +0530
Message-ID: <20261208200301.937195-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179630527077.127483.6572019673222177957.b4-reply@b4>
References: <c0abcd9333f66bc8a61126bf450f808e69354fb3.1796214124.git.yadu.mg@oss.qualcomm.com> <179630527077.127483.6572019673222177957.b4-reply@b4>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: -Fmcv1tXZ_g7GDacnwfpsQ5hTZgLfB5r
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b186281 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=TL66iaURr4ayr_qNRisA:9 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3MiBTYWx0ZWRfX2c+IUb7at5g0
 hcN7lis83YRisAbu/gw+DJVFNgIZkqFaCM8Bk7KLDr/kzn3xTROK+h+ZaBc1QeCUkGphDt4tFUH
 uGBpLMOSRrD8tZLaHD7SSabXYowwiK4=
X-Proofpoint-GUID: -Fmcv1tXZ_g7GDacnwfpsQ5hTZgLfB5r
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3MiBTYWx0ZWRfX2OgMI2p5ZVxg
 ljp154Q3jn39cDnJYkKzsmwpu07bkCBd1GWrN0JFKKsNmDOEUCVNrvzAfqRYVqQsnzjQoEQ0NSZ
 GCAWM+4tlrItbNJN+qrcYm33oZBcgtsK4q7oO5wf5dB9CbV+CDR65DxqmBpTcKdi+Cl/G+/tvD+
 IeIy6J/MIq/kN1BcYJaqTMZfgzGBzcDF2oaicGj81FXxCiqBUxM0mm+WpMX7pNkFDGwVGO7G2/U
 aQNpqCk51zQQPurifvGEhm/qtb8+i9pezRF0xCtdMyH9HJMIxrdJ035L2+EFy7BHaZXBHHbgMu3
 15gjW5/0WANZlUVC95H8UMSZ3meS9pmIMzaR5pvz9FP8TntJXWnnq51W8GnzqRI4hU8gavSaHJS
 JQ5b7PYtJeuiPtg/frsgMktvehUmOJcKv+/8XFR+Xl51ufV+KpkDW9DhUftNb/viJiuhcBy+DFh
 tRzsd+vKutakV7ijUpw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080072

On Thu, Dec 03, 2026 at 02:41:10PM +0100, Krzysztof Kozlowski wrote:
> On 2026-12-02 17:52 +0530, Yadu M G wrote:
> > Seca is a Qualcomm automotive SoC.
> >
> > The Seca SoC device tree using this compatible will be posted
> > separately, once the bindings are in place.
>
> Same questions.

The SoC and board DTS using this compatible was posted the same day:
https://lore.kernel.org/r/20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com

Sorry, my note made it look like it would only come later.

Yadu
