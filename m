Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618181;
	b=vV4eIxLJXfmMi/1EocUac9A3rWaj96YXXonWtLfiq2fcsGOe7HcTOdsiyJrd11DX1juP
	 +21tL9cn+MrkX/v6aY8Czs3BCjEZMh9S12ym1uvODubIYCOAoFT2T+81UffUpmSpZd0i4
	 aXf5VzZil7roFQFpZPd6DPoCnkuAXtmo8+Yesj2Vy0qxzRu/U+XOCrfehOGy8oRNT0aT3
	 7qHVhuQrLmA446QNhcAY6RRX/EGVW8tBNDy2H44kNR4xWL+ku1KUR2dOAvfLF2d6aDpgl
	 C0G4Osb5X6FTsnQwuMZHv6gT3F4XCO2bcqNTVY5Bp3hPvni9CrG+WwroK5z6IE57LFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618181;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SHjTbm21gMxxh6P6VL8dSY2G9HCHMZNNFoTrNz54sVE=;
	b=2i6Y+aockW4TPyusstiaCPek0KH4JuS0UXHKen41R1VXEu/syd7/c/OXUw9BohoNr6dL
	 lMjUvGxVSnTegEOxSVBKRDvKqeOEpKQRj5YHHRCC73UwUBkuWY3uI6ugSrDJUis7qYSts
	 vvjIwNCxgEeMrQaj0nijdgIB7jMAbjxMbMaf7ogKf1cW50ikGMTPD+qF5eZkFtphb2+sd
	 dQ0Ejx6n2azxQ3x9Ocb+u7kr7xxXEl4cgOSW51Z1dVOFkh0GfvU3KVdx0xRUuCjK4cUnM
	 DuItQrtFl0lPKYltOohxpO0wbllVnrDSphxUfWTH5qOzqWfQ8rOSS7QbI/Okd9P0zJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IFEcG9Qb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g9WkSXQV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA283606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 18:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA283606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IFEcG9Qb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g9WkSXQV
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFtwqM178872
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 18:22:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=SHjTbm21gMxxh6P6VL8dSY
	2G9HCHMZNNFoTrNz54sVE=; b=IFEcG9QbZK7X9Dw9o/VAcNwIocRZgPxHtIPjRq
	vWW9e3TcJE+N9hb5M5j/nIpACouh+06i+Loh1ZPidoFbpdWQhIICnazGEh6O+B/I
	FnHC8IOPQaVUzu7Q0lco7Da6Ekxo0kyQRKzGp7SIemDFyi/5+7SavDcC0NtAcCxT
	hWJgcLu+s2IPrxbsVf3sARjqfyHcjIofJvXDGll0g9MQmoq8y9IQrbzRzOzDvlfL
	IJEbyShE/QRasg6HiScQyUft4dX5wCEHyep7ISoeHpjo9OAReW+Bp6Haxa0cxNAB
	iWY6DdidpDQXfRILmkEBtv4CBptW9IQ6w6QrgH+V4sMwOX2g==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn5anh8vx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 18:22:59 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0329e57eeso20824065ad.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:22:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797618178; x=1798222978; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SHjTbm21gMxxh6P6VL8dSY2G9HCHMZNNFoTrNz54sVE=;
        b=g9WkSXQVcJqA45dUK7cvyvP6mgaWMN1sugO6tookTWC5BU5FsDo6g7zdHCO/zgxRdF
         t6zdKc8v9LqKHX2Pv5DIKaPX1UyREefezGb1oDHDglKeA/0OXhzyurbslOyRMX/yOyZO
         fH29A7nhocFTqa5nYi74KtL0KMCwoX8/vTcp5g+i+4+M6Ro2Umzpn6uIuQT095QoIm2N
         de5H8QCsn2U1+RTcDFh9itXfv6de7FkjyzpfsdG98icFBG+7KGR+7F7gu+IfgsgqZqxQ
         Z5B1uzUKra7fiiC7gyfo2elZ3D2Z+af/UUddOXH2VU1c7MkByRgH8RNoWyuUMWnmCK2q
         YDbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618178; x=1798222978;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=SHjTbm21gMxxh6P6VL8dSY2G9HCHMZNNFoTrNz54sVE=;
        b=FvFKjDWnoPiZHiiQbU41Zrve5DYOk3/aNCWg+PkPc5SQeNl5HJS9Qhjp2Ul+UZSlTq
         Al+VZIsHGJtZOKSxz/NbsgYkI2hLgTYWRwl0X9XBqd4E1rohPTIkZnT4bgv2KRmxYRjh
         fB872XSkXMK2nffRc4rPisVCpEXg7rsp6LT3VO4ASIjTx8KdZJ8n8qajp81QekXB7I1I
         T5iWrOPol8mHdreLd1Q18nKKkyOKhZ9Aj8NPAtKrifTHPynNbMMimcUkFkBalQd/NAli
         pITiY2hlQrtvggxrGfRvXVQtMbCw4Oy9MsTvufv+JF8GqMNzbnUubmj8F2HuOHVDb7HZ
         cuTA==
X-Gm-Message-State: AB4q+uFxz7NY50nqKMAQAmaoSXGcdECThZ4JNot/rYRaws+p/0uB6VCV
	kn3El1uMUdU2afOHQtbZwe/Kq/j00Q4aVPToHSEEWIXwAVN25TjRlRmQlJxGy9q7wyQ/VJc29Iq
	ZgFKTHFiFFWMk14o8gdcNnuopip/jf0W3eaUode3BzUpH4BPC5MQZq/Wi/6gWh+Sw8Xju
X-Gm-Gg: AZFdTZeqNv+FAjW6sKoXIWlRyKK4r7cNoXR7ktei4Ed+F4/5XGXx8120zXka6DBFXj+
	gCrUQ0u6fDhN+n8OIymixfKMqdJJPZra+nr1JWm/9rcjSnP5fIMHOCd4B3qOWCHFCGwKoCLbGzN
	xzKO/IP9IzlPCF3ofuyE6YXgdbTXGUZxGJR/9t0hlJjoYVDV6bc8IiXFnRATqGk0cOM6M0p5yU+
	T4+Mqsc3Cr6ykIciT7HZllnauwz8LLSzvr5ren5ubyaikKQAhceijpkDJS5bYmlrtWJPfJU9CKC
	BOvEQNQXnq99PUjn15akbrtqNmvUq/nm918oVZHgr4RojORZ9AQL2UAuJJ4hDrADpgMHwGg4tMq
	L9FqiRnk4Tj8RikWzJjPcCdsyqBnfYofuf4iCp4SrdbOeL20qFoGeW5PlQ5gsS6BB3PtLD9dOIY
	F2mm4rf5VbfTbvkNOr6nqp
X-Received: by 2002:a17:902:d4c4:b0:2f0:5e53:8db0 with SMTP id d9443c01a7336-2f548a2ca55mr63421055ad.25.1797618178005;
        Fri, 18 Dec 2026 10:22:58 -0800 (PST)
X-Received: by 2002:a17:902:d4c4:b0:2f0:5e53:8db0 with SMTP id d9443c01a7336-2f548a2ca55mr63420905ad.25.1797618177548;
        Fri, 18 Dec 2026 10:22:57 -0800 (PST)
Received: from hu-nmalempa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9f049sm107902865ad.47.2026.12.18.10.22.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:22:57 -0800 (PST)
From: Navya Malempati <navya.malempati@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 23:52:52 +0530
Subject: [PATCH] soc: qcom: qcom_stats: Add support for ADSP subsystem
 stats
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
Message-Id: <20261218-adsp_stats-v1-1-3f90e6a748c2@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAPt5JWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ML3cSU4oL44pLEkmJd81Qz0+TUVBNLA6MkJaCGgqLUtMwKsGHRsRB
 +cWlSVmpyCcgEpdpaABU4YnJuAAAA
X-Change-ID: 20261218-adsp_stats-7e65cee4902b
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
        Navya Malempati <navya.malempati@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797618175; l=986;
 i=navya.malempati@oss.qualcomm.com; s=20260423; h=from:subject:message-id;
 bh=cv74o5PTLqovtmaR3ZX1klWck62ICN8Xqgdn+XWs2vw=;
 b=Acbh1NWWcdtGwYEfO+id15HKwEP4/pJgDADZwoMHK9bmPrWemOcseoNLZipdVfzwrc5/iEoGK
 biZiIrj4g8UDG/yCxHfwJ3i5vPzVkmpFTl0hpjL3C6yXXPfzFh3WqU2
X-Developer-Key: i=navya.malempati@oss.qualcomm.com; a=ed25519;
 pk=XWkaQ4rYqw3tflaJ4YH+9iUHSq1kn9eQh+CAbSvNrdI=
X-Authority-Analysis: v=2.4 cv=Q4JHcI2a c=1 sm=1 tr=0 ts=6b257a03 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=95GhvVOJPIhwer9nb7AA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA3MyBTYWx0ZWRfX8SZU8pRUBcfo
 GiIrYEBK5GM1hBVjALSKOEms+1ssKVEbNzeZBCpEkCR1sL6Y2txvnPyoO5wt5vzXb//Uw/OXQbb
 HT/GrPfwVSDFoodmaoqLNdxdeFCoEdU0/W1GS136jTHWuYY1USnQ1k0i2xQNp5DjzyPUmhl9gSE
 xPHf+1gd+r/OARxHOjS48DqspbpSEMQ7tZYs/2WRZ3kGmSo/eS0yzZIWVyv6g/JbW5PIolptmuO
 GOyz41cS31TUi0kQSGPzRRHXRIOUjPSyeBYkvelhUvJaoYhxUKEENj7IfoI+BTc8NQr3L5ukoPs
 g5iMBiHbxHHcbSHEGX8WIE7oGKVxMRLqmYx3X5n16URCnq5i+tehN+KpOI/JHX1d1sqWv+BqhuP
 YFJ4pGUfTgwznhUv7yiWTHvSQW2dy7xHyQ8k6lDNoLwbVJr+2TaklhX57K5YgJaCXIw9niby9f2
 xDFq4rNqqHx5/pg1Dfg==
X-Proofpoint-ORIG-GUID: HzhiPSeOuCq79AupxCjo9q9jMa-AnTF7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA3MyBTYWx0ZWRfX0YCo2X4ZPqPF
 ov2yjI64FqrXbckY1Yfh8XvccDV42qFcO16LIN8zRa4FMLbj5nIWmCQ3ZlyEpDP4kNPUH1pWnPq
 Ls3usH48T79J//pFBoaCW2ahd/HibOk=
X-Proofpoint-GUID: HzhiPSeOuCq79AupxCjo9q9jMa-AnTF7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 suspectscore=0
 priorityscore=1501 malwarescore=0 phishscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180073

Add SMEM items for two ADSP subsystems stats which are present in Nord
SoC. This enables display of LPM stats for these subsystems.

Signed-off-by: Navya Malempati <navya.malempati@oss.qualcomm.com>
---
 drivers/soc/qcom/qcom_stats.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/soc/qcom/qcom_stats.c b/drivers/soc/qcom/qcom_stats.c
index 2280014d93d3..7db64e02e464 100644
--- a/drivers/soc/qcom/qcom_stats.c
+++ b/drivers/soc/qcom/qcom_stats.c
@@ -43,6 +43,8 @@ static const struct subsystem_data subsystems[] = {
 	{ "modem", 605, 1 },
 	{ "wpss", 605, 13 },
 	{ "adsp", 606, 2 },
+	{ "adsp1", 606, 66 },
+	{ "adsp2", 606, 130 },
 	{ "cdsp_nsp", 607, 5 },
 	{ "cdsp1", 607, 12 },
 	{ "cdsp_nsp_1", 607, 69 },  /* newer SoCs (Nord) use a different PID for cdsp1 */

---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261218-adsp_stats-7e65cee4902b

Best regards,
--  
Navya Malempati <navya.malempati@oss.qualcomm.com>

