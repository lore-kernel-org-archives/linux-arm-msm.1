Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336587;
	b=00wn2ZNEG2CiVoASts5Gz0LgF2F51YraDQ5XU1KMITyaVNa23CebnG78QVCeyVxlcMwx
	 UzvXfNRm8trrpaakWEbKKOTKVumxjs/DcwzO+E/Ch6Op0cd8tpEquo7NeLQVDPBzKksTj
	 raymgvxzmlXV8IhEhgqdGxmb64DJU7nYa80rSDjYaR3Ewb0r17WYzAtlXKx5JlZYJdA9I
	 zYx8MDRYHuw4PVJWzuEDqKrAHxT9dvWv4vKFhtVJVo1sTDXxDnL8m1nLbGy5aSVlN2RWa
	 9zIjP82aBnWmfjGd0Yzsg393xByEVOE0IIvWjGLVsiyJtX0ymsXml7eNh7XMM14JiAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336587;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UIFzpr5UKQxq8Innj4O9uTZL5FKX3FeeSKkIBHzXZAQ=;
	b=JFUI4MRe7HAbmc5/AJzqvbzKTu0y3b7t6jVVN5iZc9rCIC4r/Ml56klCSLj6x4X1wYGc
	 WJUpPEDrHf9Tc+/TiYRQ98rAadF8wNsz4G6AWabDODDVHjPS7jr8rEK8fxiaGMJcMtqXw
	 FMMi3SMclLsHSgX9JayqnItY3k4z2qggVu9Q9RSdf9xRzFZ9uX/K0V0qqFE9azUaLTfQh
	 8kkviXoPoVYQ149WTmeNOlGigOOMefFEKePedkN9vZ44We4Z25BiqC3BrDunWAhI9LJvh
	 K9g7Q0+T/JBwvc3v0wwaNwdQyAFcg4yODg96katS+mmxKOZqlbco23F/zwKfAI7f+Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YZcZJOW4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KSyRs+rx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A8C606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:09:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3A8C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YZcZJOW4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KSyRs+rx
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF96Yq42932265
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:09:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UIFzpr5UKQxq8Innj4O9uTZL5FKX3FeeSKkIBHzXZAQ=; b=YZcZJOW4QzySUC6A
	tXwNGzBZgV+TFQkuLV7B/tBJ9JulaPHG43QR9lLBXyegWgs1qkD/eAJnRp2dufPF
	UERNPNdvjuau+04cPWSlLtsiVIKEQiekNSGumE/B8uNpSzPqG+nwg2niY6MNkoFQ
	tKWQX0Qa2wmHlOC1tllCeFYSDJ6uP/DcMOX04mmFLxd5uvTMTUm4zjgnrI3a7uO+
	r7E/k2x20DELDNEgzt3UImZ+0/GsSU61nMvAPYAZ9cqCmGwQvAyB3GpvU2onp4Us
	EJLJigvVdLg1Nyq0LFYTIltzwEx4IUDRHSQiHqP758gu14fSDRH14NMvhUI/2y2z
	DQGp9g==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd527rc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:09:45 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so880581a91.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 04:09:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797336585; x=1797941385; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UIFzpr5UKQxq8Innj4O9uTZL5FKX3FeeSKkIBHzXZAQ=;
        b=KSyRs+rxrZ5pBOGYDnEVhqMZ//9shFO046MRpNSq8rUMgdbFU8fAdC7/90ofZPGGlX
         7tVGxMXvlhc2sg1PQeh4ely/vHoneokaGMCz9GMTQ6bvR34+XGJ9gRXlXszF25tolcmS
         O+iLmTK/GHSZbGUn4iMLMRkzMNLHc0SgiY2yKf0Ic5cCCTcooUG1yQvDPBqpjifepG35
         W0FQ9fKqKnHh4OTFa6DYkQr/zKZ+BiSKxouAg89ol/gHFW0z+ONB8JSPAS55izblPhCp
         OU1XQeiPTBkzDV8qWQ+UKDXwQT9TzXBLRYeyb6PYhNDyI/NMzGSgUQJ1uQh69+Ag9nZC
         dZeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336585; x=1797941385;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UIFzpr5UKQxq8Innj4O9uTZL5FKX3FeeSKkIBHzXZAQ=;
        b=2yx759Qy3Gv1E87UH/YI3rRGvTmA1xOoCbM/bSY/MbeUC2+ZOWWQjU9G8TPumSRQCx
         CF2OKA8GpFy4yf8xjV5wKX1DeRYsSkDXGa8ed6vbaToBiplf5ZcKZosVwreJMrrQ4sWw
         b2dj+f7XECggT+m3G+tFyusEl8/LQ2K9EJzpdjm8gpNGgf2iBvUVRDF4rFLrJjeKR8TF
         SPgich3vi8wkBsyQnAhYYBsxHqVpB23bi6KNPBxO2pBtxfzuNfG/eOXFkcvtMZHMPxpd
         2aEcE0R67C2uUiT4wAS2soZgrgvl2OE5xaMSf+pzs2GM6iNV3U4+T41MRzTwfeSKSC9D
         3aWA==
X-Gm-Message-State: AB4q+uGaAr+3Q8IQm7J5XP5FCdjRe2vSYrwyPDBInIHrlhfhXzO6JPBs
	+ayXxwGeWPmUqCua1ldicPTVzo/EvgDyaqChdbbUq8Hp/wovNQatr//KLVJilC/IhroAgELaiQj
	EaqIL34/1YFP6Q4/YmCXJwCZGfTDqCcwTeTHpIPvqbOyIlahetNoivVLMCs6sFzmgiKjY
X-Gm-Gg: AZFdTZdbDMm6B4/8bLibg6WhYVMGHXtiXSkKwFA+5POGB2qab6z8fQTF3X568EFis+X
	UPksUIETIgYQPIcLMQJaU2yNZxL6ab3bFtMLqhrmBNfTN0QgDXxOX0aH26fnvDu7jrOoS4E9w0o
	lU8SXD22DhcLkJQforyy97PFM7tay6tTDp9ycypQiwXNXoyk5kG1aOWk0ejwah0j1lsemfDnvBv
	i8gqbvKAz10muzT5Z3Fv+aBKM+VIMHut7cbDlIhkaiOw9ktQ2QGwGChlFyKqihcINgeY0FxyxFc
	yis6i+zdnQ1mCeLavrAGlmFSVr0mOHIOySc3SUFUhP9HLBhH8KpMqa0lYnUnSRi/DPH3kqR9yL1
	84RlZsCCwml2Axg+GvD6K0OAiUATO3O301nrZNv1KN4o2cBHXoCv3PHJiYokMoFc+RYmDoNt+yv
	uro9s=
X-Received: by 2002:a17:90b:1b10:b0:3b3:c04e:4b61 with SMTP id 98e67ed59e1d1-3b8ea01cf3dmr7351598a91.47.1797336584567;
        Tue, 15 Dec 2026 04:09:44 -0800 (PST)
X-Received: by 2002:a17:90b:1b10:b0:3b3:c04e:4b61 with SMTP id 98e67ed59e1d1-3b8ea01cf3dmr7351570a91.47.1797336584078;
        Tue, 15 Dec 2026 04:09:44 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4acesm3716665a91.7.2026.12.15.04.09.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:09:43 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:38:56 +0530
Subject: [PATCH 9/9] arm64: defconfig: Enable S5KJN5 camera sensor for
 Qualcomm boards
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-hawi-maili-camss-dts-v1-9-7ab989575adb@oss.qualcomm.com>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797336538; l=734;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=ZPzxFAA0+Bnq/CstMHgNVonwKAxbh3ayohvO85t/dKw=;
 b=vpAogemSK6hDnRPwCauRYZLylTjGIfSj32Kp/zwcuuOTTuQ2k6DRXe7NVNGtDFj73geEW1HIc
 akM2NefhBZRBzGViEebCaahRObL3zkdafuK+9HEEjRTF2Rcbs05GRis
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b212e09 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=xpjZ0Ymiy3z0-qgt9i4A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfXwBNjsna6vUc4
 6Bdt0xjvKqUE0FtXfCdvNlqiRqi/MFpbUPcM/gWnZXO29eT0L37dRP4M0vDOlch2vf6BbFN6ViF
 dIgv6W1bksNT4bAkS9r9d1ANCsJz0uorflCHKAtUzS1aIk/B+O4AiKj55gWPXMeuo3kxt/cPty+
 kyzqdwrbvItIYBuE5gTH6/xzfMJlfhVVh51Zs2PX2fhg+TBHa/+e4KwNZ5SVK9M7RY7XGEjv6eB
 p/YkgeBFKC0F1sHA0pCItTOTFfTMq5eXLQjAZOAIuckTc9ZHTgb8e5Jx8ed1oQ951WQi/Er1bzE
 FWthapQxkZXQjYkmzjLrAgqChiw7HOBc4LQaJ5D/FXtRkknquFhE4jNiMGGrW1RY98r0d7TIqjL
 5/RFDdNFfXDVJRX03KmQLuEFpZTYe4ipMHnu9KR/BL06+3E+GQ4eds9oqWMSmVjcAGwpFDNh+zC
 a/NmTl3gyhW5xysrhXQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfXxk0E4TCzMGxw
 JGKP7ebWJVG3JM2WCebNbNct2wKjSLVefa4TKMHp2+q/EiLLcmkFwCA/LC6uYnnVYN0kKdc722q
 kOCX/r1rulNppRdXWU8JkyZ0ESjwoIM=
X-Proofpoint-ORIG-GUID: puCQ7cbRHikJ0zhNTTpBxDYy4FsconWh
X-Proofpoint-GUID: puCQ7cbRHikJ0zhNTTpBxDYy4FsconWh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150048

Enable the S5KJN5 driver which is used for the camera sensor on the
Qualcomm Kaanapali, Hawi and Maili MTP boards.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff10117e31d1b2a2043c0b10f9b0e3..168632e3b0f7fc8832c127e32382f969863fca23 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -976,6 +976,7 @@ CONFIG_VIDEO_IMX412=m
 CONFIG_VIDEO_OV5640=m
 CONFIG_VIDEO_OV5645=m
 CONFIG_VIDEO_S5KJN1=m
+CONFIG_VIDEO_S5KJN5=m
 CONFIG_VIDEO_DS90UB953=m
 CONFIG_VIDEO_DS90UB960=m
 CONFIG_AUXDISPLAY=y

-- 
2.34.1

