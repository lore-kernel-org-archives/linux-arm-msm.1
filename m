Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796509577;
	b=rYu7Wx43iJu+Gl4fEqpNtrrfS0BV6P4H+23DLN+zjRglVSK0z6gKRnHkP90POzrBQIbH
	 Un1Jqz/ZCzNeUwMAkzI+me9krIyDruLB5W6Ny8LQRibb+HRiBOqJFnRsIvS+IAffL5NEM
	 EblIf5vqPkbawwgKVfK7mhpgrtlxXxtiWBuBZjvm7Ezgr1F3OUfszq1Lsej0UFrTNKKJB
	 ovMFv7Akz+qTYto3Dh8wNLCES9CngpKnkijyMDCRrpTvSbdandW5hbX3i9u3GOkO+4nA7
	 tBmmj1AyUYgs5mFZHeSRMX8On0nekWWVjvKxZwWjRCmMHLZvQQQjhsUvoNDuS/V6bvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796509577;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FBPsQ1+biZlBv1Q8wO4LIhSOaerzhMsBXOILdcdSlZY=;
	b=Ee0SWIo0OUy2DESXbAF9MX+8qrugflhzTw8THWqfX/1AX7Uk5s7eVssW/+K2J2Lf7zTE
	 oGHl1oqTl3iu6zTZbfSUMAvhj48JZ2R/oyLD328PAIp3PRG35jBnXbV4+W5dkcHIB57jH
	 o153oP7pq4wvkbvcFz6scuU1W0FzLFPTMhCKsR8rqS5ZOXYLjfUTJVRqC2OBT+/smt/0L
	 cA/XpPvUcdnbokjY/nv9T+Hg1AIJw99yLLf6VrFErnZgK2NAg+xEV/qWykVHdaO1QegW6
	 vC3VnA/nywWchygYkxST987JnixcT1VDiTVQPR2qMeUgwT6rke8E1OhvDCqGeVqIQ9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="MEnQ4/sF";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EKP1Lggn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7985606A337
	for <linux-arm-msm@vger.kernel.org>; Sat,  5 Dec 2026 22:26:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7985606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MEnQ4/sF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EKP1Lggn
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5K69pB2786351
	for <linux-arm-msm@vger.kernel.org>; Sat, 5 Dec 2026 22:26:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FBPsQ1+biZlBv1Q8wO4LIhSOaerzhMsBXOILdcdSlZY=; b=MEnQ4/sF2gCiodL/
	WsTIG/Md+NNd19CHR2saIwPUh5k6USW4u4wosmwFmiCtKyOVZ+fJDCCNHvaqRAzG
	2h++bUcDZgo9gBB++9rMioLXSpygAXNlsW1pYfb5URGrNz8euj8adzfpzarM8CB9
	YihM67g4kTMzWKjuXfvT9FKSq++LU/DmDPgV9X9/yww/1njWzicnR4CmMEzrgnEY
	F0RbwUpFbm5Cm+U6L0sPBqLwMphFbXX+O3r+Ro/xx4lttRIpUQEunUwoe4T1NZeY
	MNXA8fOIs+3Z+uz7ph7HDxTYrm3IX4wxPWPRiAapC9b5nJ/eWaZ/otQPC74vwgz6
	nhZtLQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc27yj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 22:26:15 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94960131b4eso416459485a.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 14:26:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796509575; x=1797114375; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FBPsQ1+biZlBv1Q8wO4LIhSOaerzhMsBXOILdcdSlZY=;
        b=EKP1LggnKFqVUaszXRutiEFob9D6h4Piq5cBYKb+EjNn/19S9vVYCe0lNVJ5yWgmLi
         X+t2q2jaC4HC88YOFDjHT86B41kU3IK5sGcgzxEAdRRfajhPBsY56IYEE1PMpKne4dfm
         2MTK2JYTSZejRB4P52NRiEs4W32HDRuU9u07T2Efe/JVi5NEeZW8rHq5DQJekmvwUOGZ
         RTcch+dwU5HvFXFUNgV808Q2JX8qtG9t8rAxulLFF36xT/23b4OsIILQ2T570qICfBWL
         zdtusJRvXwKm04zjBeTbZdQ89wM+xlyD6g/SF/7KeRGfSbe5vCSl8qpdAIlWLEK9jbfP
         9XaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796509575; x=1797114375;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FBPsQ1+biZlBv1Q8wO4LIhSOaerzhMsBXOILdcdSlZY=;
        b=JZvSzPZJvShAnvS2u0WS/b52MOBLqZ1NJlvF5m9R1k5SItTdDhhMLyG7JbhVDWIoBo
         Egqp3rZPNZVIwc4z/NMQi/c7aqP2e6QGiFEaBbfqyagmCD88mMFt7+PGkHo26m/9RSKf
         yRcWB0LOQxDW+73ItOa6dfyZeketipZPtQnMA9q24A8nvDxWdpBKIjwsu/tEJ44NnF2S
         +BuJgtmbmWt718tPvLjZjlbyVHnmhIe4Jg7QBjo9ppK/Q99+wTkVecNRhMSQ4mKrCYvM
         W2sz4QuewOnUB5ZUuUurLiEUsq/cTDNP/4Eiii7e63A8w6IyHk9bVAIT0+MlolMNWUqI
         tllg==
X-Forwarded-Encrypted: i=1; AL+hErG8e534kPcHkL0CYujlVVLDSvbSEb1g1Uv6vIJQm4/SMs6FiexOLUWojR9CMI707Z67uxKKKCaxGlweBwNm@vger.kernel.org
X-Gm-Message-State: APuU4Z9veatl0bUfgGJ1NJwZX6uD/Q63y/9CLdovuqE3dsnGofcL9P4F
	zYGP5ceTjF1SsXo/t7BnWjZrua+lRkpXhKPSSMJlBpD4aRXVhVRhw51VfbY5LMfaxwwII8X7JVn
	if9C93vF9rMBgElAcm5L4DPTfCwdDUSIXqBIuOmH8ZkuRxUzdYByT7ZSfvY+35j5ZwqTO
X-Gm-Gg: AZFdTZd21T2n4usMN5kKJrmViGGS/eo1ymW0p/a3HZ7DwDeDnWtHKaIrqPqk1ukJNVc
	C2NRgsU8rHd58h7db7QvopCGWPFgtncbGKU6FFnsZ1013xmEC3JQSE+JxNKa6p9MQWyO6mXUSvq
	5yfjPq1YrCmon/r+cHszo1oZ8p6Ey/JN77tV1iOozS4WG0enT1xnvrBmSBj8G8h4OXl99X6a8rC
	A+FzQiCfisYluWv+5IXrDXP1pYouv8GSCAVesKSTLPYOCZkBDrLtL06LPhwgbXjea60Rldcftv6
	tSiyhvI0IzPnK3kzDxCat4mDy6PAT/DtSz6vwD7kRHGehzz7w6huNhRzmVshqSNf+6bfhfGcBDt
	9MARpYu5Yqb86rkf+3DQe36hReJFjJvUDdekfBus1oJ7uGenYBYq0xsI=
X-Received: by 2002:a05:620a:31a7:b0:949:752d:31e6 with SMTP id af79cd13be357-94a82f1b16emr1003315785a.79.1796509574954;
        Sat, 05 Dec 2026 14:26:14 -0800 (PST)
X-Received: by 2002:a05:620a:31a7:b0:949:752d:31e6 with SMTP id af79cd13be357-94a82f1b16emr1003312885a.79.1796509574408;
        Sat, 05 Dec 2026 14:26:14 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe06edeb7sm440147035e9.11.2026.12.05.14.26.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 14:26:13 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Sun, 06 Dec 2026 00:26:07 +0200
Subject: [PATCH 1/2] soc: qcom: mdt_loader: Fix segment bounds check
 overflow on 32-bit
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
Message-Id: <20261206-mdt-loader-overflow-v1-1-9bf8e7781247@oss.qualcomm.com>
References: <20261206-mdt-loader-overflow-v1-0-9bf8e7781247@oss.qualcomm.com>
In-Reply-To: <20261206-mdt-loader-overflow-v1-0-9bf8e7781247@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Andy Gross <agross@kernel.org>,
        Jeffrey Hugo <jeffrey.l.hugo@gmail.com>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2361;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=BMburZzfxI1gEqW8MmZZ557E/BdxQUDWmXDTIMMx3cg=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrFI+Bcby+olqWqg33NniASsU62vDFv/ESV2CNx
 VN09EeswJGJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxSPgQAKCRAbX0TJAJUV
 VsPnD/0Ugn6OeITQ4oW/gUWxkcQmRCxzN7R3FeSu6nAsDalatlwmSLtSqVfnzL2X6sQmRra6Lcg
 vQFdwYEQQjVK3asbeAzKhmW6/QQOUQ4jIAc2UNIY8rUI2oDNyLy4Hez30Ib5tyDgVBBfMocRrmX
 FkxknAV8k51dZvpsBm9/2KWjnQo8mWcWHYzQk6Xs/Noa39qooXrlzzUvLIIKJ5ugXeAA2CqNIiK
 DYRfoybAGgIJazMukB09oms/RHX6D7KUWAGY6miz2/6ma5FYbYX2WF4q/qnasTIjXFrEy9bud6P
 waQu9RqWZiAew7kDVbNgvd7y992PasdIQMtsrqy/mWeErsBEa4f/FR9TW1QVWZUGlBI14GjyDKr
 1eyOwF7IKvWxmqqrscBpX/su4sdY4grcJ5EtKlGtBNyhfngjNMBHPqnGdBcNDANWZSZnnT6IyWu
 pIdoZeACWusenLfCscDYJICVbaPzYsi1cZrbZvEDgVO30c4NwFZPlIttxQ38ElLJWjO/CJe3Ouk
 aask6PYSiPYlh9t6pQa7/qPpkFv1eg2WNsYHDT9Cc2CyOW4RyzML9fUkpDRyIkzJQPeLhcCh6pY
 YHUMHkd4P70dRYAzwNviJHee8gyTnwN1i7gD6A3gbpzo2ctWiQTNkB6AjRhyUd2yp0QOxOhZtAY
 xU5CJ3lPZBEZ7Fg==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA4OSBTYWx0ZWRfX+P6fJ5ZEvK6t
 MraYuF4Wg2s0yzhRw1O035X2aiwnVAZLpegKHnVEZyZn6+GmkQY/3YmlCvVKAdbGl+9yjEbtqlt
 vESL7pXuuEgqvgXnkq+JeEZXJwfMCJ8=
X-Proofpoint-ORIG-GUID: 6exoRPTdaOyLEghEmMnPbxDhwmrU8GCj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA4OSBTYWx0ZWRfX2CfmCDn7htx9
 FucM5xgSS0rmsN9ElS+QQA8VdzEcNeJzVFIclfELr7hdtLhQJdMnfqCFfll0SaYLwkXrD2ELuIt
 HHORN3m9ON+u5FDKtAh1BMp+lcm+aSNi2BQsvYR2PunrApkHT8GdKdzZ3qDFQ5f3o4rDtR6hubN
 gRwoZZAPIhJ2u87KphmUKnFJcIaKijp90p2Yb8m8PTsd14zzS2rf0ncEcWQRZcRlGV2OZETZM2Q
 3j0jFFCx2aM5E8UuhGH1twFa8MhQJz7J/rPILmeZl3zOXTb5+vL21uCoptJV5zVfCpjMq3AxX6V
 4uY/OPaB+veQ99+w3jJ67vBMkjm4FMwMSstjCRMc73yn4Tq3yoC+eZ5ER1EoOC8ncG2KzMz3zbx
 2MWM/KBoS6m+5dn+r7gV+eV6YsdhI2gPfmssQ798xQnCrDsR32WZZqfBbDu5xSvCiM55W9hnThN
 1aEb5+cHYHwdsh/LHvA==
X-Proofpoint-GUID: 6exoRPTdaOyLEghEmMnPbxDhwmrU8GCj
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b148f87 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=dJvcNUciB8JXkzfjzcMA:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050089

qcom_mdt_load_no_init() makes sure that each loadable segment fits in
the memory region by checking:

	offset + phdr->p_memsz > mem_size

On 32-bit platforms, offset is a 32-bit ssize_t and p_memsz is a u32,
so the sum is computed in 32 bits and can wrap around. A segment with a
large enough p_memsz then passes the check, and the memset() that clears
the part of the segment not backed by the file writes far beyond the end
of the memory region.

With LPAE, the offset itself is also truncated, as it is computed from
a 64-bit phys_addr_t, so a segment below the memory region can even
pass the offset < 0 check.

Do the bounds check in 64 bits, where neither can happen, and only then
compute the offset into the memory region.

Fixes: 7f0dd07a9b29 ("remoteproc: qcom: mdt_loader: Refactor MDT loader")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-f20c72c2-eeec-496e-8e64-0d17d216e416
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 drivers/soc/qcom/mdt_loader.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/soc/qcom/mdt_loader.c b/drivers/soc/qcom/mdt_loader.c
index 0d55e9e0af3f..0009e9a03e17 100644
--- a/drivers/soc/qcom/mdt_loader.c
+++ b/drivers/soc/qcom/mdt_loader.c
@@ -346,7 +346,7 @@ int qcom_mdt_load_no_init(struct device *dev, const struct firmware *fw,
 	const struct elf32_hdr *ehdr;
 	phys_addr_t mem_reloc;
 	phys_addr_t min_addr = PHYS_ADDR_MAX;
-	ssize_t offset;
+	size_t offset;
 	bool relocate = false;
 	bool is_split;
 	void *ptr;
@@ -396,13 +396,19 @@ int qcom_mdt_load_no_init(struct device *dev, const struct firmware *fw,
 		if (!mdt_phdr_loadable(phdr))
 			continue;
 
-		offset = phdr->p_paddr - mem_reloc;
-		if (offset < 0 || offset + phdr->p_memsz > mem_size) {
+		/*
+		 * Do the math in 64 bits, as the offset and the end of the
+		 * segment might not fit in a size_t on 32-bit platforms.
+		 */
+		if (phdr->p_paddr < mem_reloc ||
+		    (u64)phdr->p_paddr - mem_reloc + phdr->p_memsz > mem_size) {
 			dev_err(dev, "segment outside memory range\n");
 			ret = -EINVAL;
 			break;
 		}
 
+		offset = phdr->p_paddr - mem_reloc;
+
 		if (phdr->p_filesz > phdr->p_memsz) {
 			dev_err(dev,
 				"refusing to load segment %d with p_filesz > p_memsz\n",

-- 
2.54.0

