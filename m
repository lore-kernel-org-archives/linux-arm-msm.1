Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874896;
	b=057mGf123nU0UaXb6NWgQM90HRIKPIY5op99Ia/6ezJ4+7lQK40zPAhEhUvUfNKDlBpz
	 rBc2HSWqHehqORLlgqItZegWoDvwG83A86H2/Pp94wR8KfSUIzBvGWm9io9D2zjO6tKHw
	 c0Xrq+lX0cPC9ADQZA24j9oKtbX3dBHrS34xtGqf9t6fI5aqP3hlHmL0jXyMiw30Zaf1e
	 NMNjDgcoG5CmE9wM0Hxwh/p5lpfPYngVo2uxpL/6gosf/cQbbRB5YtkqB+0CMdyVs44mS
	 oB9YFMUVNKUB7uebdC2U4s1AYJw7b6URhf3UR266jzchp108Bq3KLiARJOqwF8LK2pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874896;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O1ljJ3HwKCpvclHomhYdV+VYGXs/EVCVpO++kINH7eU=;
	b=y6rCVadRxTkm8jKW1aAQZBQZOQyrw5YSGHqX9zYXRJxYWwhLcMIW9kpImT4DWevh4YGC
	 txpF+DsfMKc64J/dNmumydzKEBnzZN7pVChUipGkTP+NrMHvzcQ1SR/QiWXudxcPwcxjb
	 bA9aUYUyEKI+rYJ6RYQaBgn2g8nRJP7NzU8jC7NaiJ469u7gIEm7LtBN9+DLT+YQoUyMf
	 Syv7sDUntu5HGTX6P8NSyGeKMXggXYZqAgEnpZC5QZxfhxe6iYNY+/jGhRy2Se7wWk3c7
	 rJNhQXphcbiFUQSxwFDQ22mvlSU9shfFV0g1hFA6wD6wM+hdl/1ISnP3r4h7gMu67gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kEdJLFNh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LFpBXWhD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7934606A327
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 03:54:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7934606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kEdJLFNh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LFpBXWhD
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Mewfb1062992
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 03:54:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=O1ljJ3HwKCpvclHomhYdV+
	VYGXs/EVCVpO++kINH7eU=; b=kEdJLFNhAcsJIprbv39jWOc8AfPip7nWrlVdQ0
	1eCGBe8+WbanvckiMzpNW9PQL/0aD4ByKIapNK5xdZ4i3G/MQwdBloURNdPaQBx+
	AQkhp0egUHoYat0giKR+Mf60ocXZ4cxxk+nVYv9XqQBAtNsV9U24WU+Jw2qko/wJ
	jYT35nCaKram4iiyMcRgaQ5xYcFlPXU8w49FnAg1kwN5kxgBcFhCjW0ODbj+cqj+
	pdtRwmBZI9z06uo3VAOs7ysHsMIX0n9I4pIf/NhXywn8tB/Y9puDzuci6vI0MQaq
	C7jV1pNKEJ0fG+v4tsVZtJPKMfeS5lNivgEkhpJOoyJzXHfw==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqv01f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 03:54:54 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1383723dfddso306269c88.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 19:54:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796874894; x=1797479694; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O1ljJ3HwKCpvclHomhYdV+VYGXs/EVCVpO++kINH7eU=;
        b=LFpBXWhDy3D1bmRf7m+Pp5GZC/+VpheuMDoXhyApHAV2bbcJHRQ8YAZM+U4+3zujXC
         u5P4rt3XdPD7YRwck3QJ6kGSXrGzuPbY2unExHJpFoIM1CkD6QKehu/mWTBomAVctFBN
         b5EJoxyzGpQG/QsZB808D5pRO+Iy0sgBFXa9lRCidelaZFT2IMTCzFyWLNgm6LQ3wMEk
         SbUdU/wCg7IoFIovIe46XNwWsrvoyL1DGKJnZ85oIO/BhRT3qVTPbKqxNARrfS0LXuzm
         rfIVFTyo9FBqRq70bfdZ3Yrdf8S6Vng3MK89czvrjT6rb4vSs7A6ZIzWTpoHn/5XdBjA
         d4fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874894; x=1797479694;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O1ljJ3HwKCpvclHomhYdV+VYGXs/EVCVpO++kINH7eU=;
        b=vTMN0l+JJNbw3AQDsGqBrG1LsQYbfvWDeACvwsstpph96s6r/tk6bp0PdFqiJd9fle
         BjjbiC1a99PTkuHNWtfqO00lAmihEBxHNCpI5gf1EusLrmtCZja1fKuulg6A1GFCFDf9
         XJ+wrmGWzgCF/0/lcBnTKu4nJ2u7GzM7c9J09imoFlUecvlY4MTnKNq2ZXp5SL11c87w
         +jhOb/iBus3ED+M6477Dn7xWup8ZmNlPWW568cyxSjiYhdsYvqz2iGCnOsN+3FoAPn/U
         hAlWPTnp8uudYbCv/+Oa4k4DkdzHzrbwR4//Ow/BQhnIHHctNCrZn+mrMsG2CNADtj4q
         bVtg==
X-Forwarded-Encrypted: i=1; AL+hErGrkh21UYG013gED1ePmxLkjvMgzRacnUlv6wwVhIJlAoxzlWzrjm7m7GnjHrhnw2o1YLhx9fUaOr4sVTA/@vger.kernel.org
X-Gm-Message-State: APuU4Z+2RWywh6bx7YDNj71P1t9NRaPi4oYTvCKRBrRY5tg9cqvrASDV
	GJ/0RwQ945+wONGhtBV8KRwJC8/yIM8HRuJVmuKQ3fc+abk9j9p1cUDSHDvd3pnBev4ssjvb62E
	cwYx0x3YnVqT4TmrpqinnJmupnP0sjNIDtb+tR0vlCCxJHffw6+6SGS6+beZ7zsRtj9bc
X-Gm-Gg: AZFdTZdE2Z0AAQLQk5q3Wm7cQydzaJ1MHwGhCTbkuFaiLMgHQpXgp/NNDA5S8Ud6cIv
	uFoV/zvnjJS6E5UkiWkm3apWBy/0Acoa2rxTunWFIyJ2gQbWY7B38yhqhfM5leeHKNAmafKkGkH
	9+ZRnrY6YLKB3tu79T/0AL8pGcn1sv2FVTtMHO3De+DCK3HstPSmwAUCIza+WmDyp+crEk3WeNA
	P0ewXPRU52QNVOAlc+YO/gzaOaMA0BjTY7ReYZKT7tYv1lwJAHh+km7XxQkiUgF0xrfYsSH1Cop
	6lhQFoGQX5xHo9iD878P8kgpc8OBkIQCJ/SztU1ZZqSBs7og+/gLJVB5+GBEIwo7vTOp6IRsg9L
	QXgFI45H1d88/koHFWaW9C53sNaRCtzZ5hYsd5/HvhLuCXqo4lhg3yXL/fGxEV8uOm5prhqvWZb
	NYiO08vxzFA+LQ1aK7DYXz6e6xE2RAL9v1
X-Received: by 2002:a05:701b:220c:b0:1b5:d170:5d51 with SMTP id a92af1059eb24-1b5fe867191mr3600709c88.30.1796874893576;
        Wed, 09 Dec 2026 19:54:53 -0800 (PST)
X-Received: by 2002:a05:701b:220c:b0:1b5:d170:5d51 with SMTP id a92af1059eb24-1b5fe867191mr3600682c88.30.1796874893042;
        Wed, 09 Dec 2026 19:54:53 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe689c7esm16557461c88.10.2026.12.09.19.54.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:54:52 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jie Gan <jie.gan@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v6 0/2] arm64: dts: qcom: nord: add CoreSight debug nodes
Date: Thu, 10 Dec 2026 11:54:37 +0800
Message-ID: <20261210035442.762233-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b1a228e cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=cccT1mtDIcf74ZW_qZAA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxNSBTYWx0ZWRfX9HoeBqPBSrbI
 TfEbvtjLiSZjthJJSkzSNsn76YNxF41nm7AoLwzHFQobEubUL4gJRXwVNBGR7Hnf8ONPMz58Y/y
 y9RkCjC/0APk00jaiVTNgofruOPPM2s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxNSBTYWx0ZWRfX4/8CQeroM5YA
 wZVA8kEdasGP/br7hk+NJCcxnc9GjA8sLYvgOv8jTS301My5iwc65T2reMuM9JykR3G0brd56cM
 P3iqdThzFE8dHQWxs2b+fBWeTrzjz5Ccv5t/gKsi95wSZ60grzZj2HP1HpFkk6InBIH+ZolSVwq
 pG+a31XrD40I2c1NxwqBn8Z45pMUqm6lDTIFi3fdRDqtCHU40L2BNz/ZIQZN4uLe39STxggRD2O
 sxmbQqoAj51qk4YpUTfKSYgMx3rh3gj9gXgB572XqIEjzwbM5Yq5Z/tCb3KuMao1NqkTpkL6dHv
 +EhVovrin7EN98W/q0Og1Cns8amOlLm2tADGKTZhyymc5kKw2C3oFLItkiliq1YggZOwN0mWChR
 NKgaosJvjrwmxSO6nogsKnajHowDU0OwCxHbnSEGNSWuZRpz3O44LDMC5POj4fjjeO1W7wrT+kp
 xQLaI4dgOo6K1tb3CNQ==
X-Proofpoint-ORIG-GUID: DawlmhH7DDqoAOiee12qC56VS44LIJuA
X-Proofpoint-GUID: DawlmhH7DDqoAOiee12qC56VS44LIJuA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100015

This series adds the CoreSight trace topology for the Qualcomm Nord SoC.

Changes in v6:
- Drop stray blank lines at the end of the DDR0-3 TN in-ports nodes.
- Add nsp2_tpda, nsp2_funnel, nsp3_tpda and nsp3_funnel labels, so that
  board DTS files can disable the NSP2/3 trace path on boards where
  NSP2/3 are not available.
- Link to v5: https://lore.kernel.org/all/20261209084023.534529-1-shengchao.guo@oss.qualcomm.com/

Changes for v5:
- Rebase on next-20261207
- Drop RFC tag as dependencies are cleared
- Link to v4: https://lore.kernel.org/all/20261130141919.105669-1-shengchao.guo@oss.qualcomm.com/

Changes for v4:
- Rebase on next-20261127
- Add arm,primecell-periphid property for tnoc and use arm,primecell
  as fallback (new dependency adaptation)
- Drop cti_aoss device due to it has issue to powerup on secure device
- Link to v3: https://lore.kernel.org/all/20261111041956.3639092-1-shengchao.guo@oss.qualcomm.com/

Changes for v3:
- Rebase on next-20261110
- Drop RFC tag as dependencies are cleared
- Link to v2: https://lore.kernel.org/all/20261028075044.431228-1-shengchao.guo@oss.qualcomm.com/

Changes for v2:
- Tag the series with RFC due to dependencies
- Fixed the ddr2 TPDM labels: tpdm_ddr3_llcc_2/3 → tpdm_ddr2_llcc_2/3
- Renamed tpdm-nsp0-cdsp-llm-2 → tpdm-nsp0-cdsp-llm2 so it matches the nsp1–3 nodes
- Link to v1: https://lore.kernel.org/all/20260922100850.527109-1-shengchao.guo@oss.qualcomm.com/

Jie Gan (2):
  dt-bindings: arm: qcom,coresight-ctcu: add Nord
  arm64: dts: qcom: nord: add CoreSight debug nodes

 .../bindings/arm/qcom,coresight-ctcu.yaml     |    1 +
 arch/arm64/boot/dts/qcom/nord.dtsi            | 3077 +++++++++++++++++
 2 files changed, 3078 insertions(+)

-- 
2.43.0

