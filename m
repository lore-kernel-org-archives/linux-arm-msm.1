Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796509578;
	b=jISgCk2aeIMAFVknvh3wx3ET7pDJ2rpm1Mlv8/vFDoOvhLX67d1eKu3mjqBYmpt4ELn1
	 2DMpEHI/aa+Dams+lpG9nAbQ/aAZ//RUOJP2y8z5sH9ceT9UQ9POUoHxFTCAntGJTX+eP
	 ut/38fUNyyuuAT+1KX8zmYjVYH6YV8wVywbunGp3e1pILGFctqCCTHgXEPs9d7DSRS0Tv
	 AGtBctpmYu3saRZTmHiZMhWOHPKWVBCdFh8OAPGC9w9Ppy2w9B6TN3wQbH1j6jrcu/qjN
	 2vmm67PrUFlfBMx4IonJwUvkSY3nEM1C/Dr8kMNscH62WqTxlFaeZFhIUJEqi3c20iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796509578;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yMGL68rs4Gr71oEPlhEMg1TpDW2OQ0uOKnlvOK2X8yM=;
	b=OiFYKbfFKY0XSynYXdXTA/hnK74Q6I1Zfp5sq8FzMe0ciWNbgn0JOuhsWiIYa3uNyzct
	 XSTeYBJ24RZcxIOB6xxRCrBSXISpnhbDayZ7WrMpTZnocSxoSoBFIWmCoCX8/BMD4b+Vl
	 wAeKw5MuqlalagK4D1RYKO6xfXvM4CulSL/lrn3KqyLSIsVUayErR83znB77/eIBDymAo
	 SZ1RHGy4WimXC8BnZ3nED3Vh7e8yIZXseUm8uP08/XrF9WJ4JQteb71tSHtaqHEzc9r4j
	 ojYFs1fu1NFEGOVd4ioVbHBg+NEmUFADAeQUFpprE/yxw6yBGWHuGcOFU3Pgb3NNXGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QMpDV8NW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bCbZKXed;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FD98606A68B
	for <linux-arm-msm@vger.kernel.org>; Sat,  5 Dec 2026 22:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FD98606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QMpDV8NW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bCbZKXed
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5K6RcO2394017
	for <linux-arm-msm@vger.kernel.org>; Sat, 5 Dec 2026 22:26:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yMGL68rs4Gr71oEPlhEMg1TpDW2OQ0uOKnlvOK2X8yM=; b=QMpDV8NWCVt1Jzfr
	Itvad5EHGEZrbCT4tVy5FpCP1vW8kjlnHCgudHCiKd38n7xshS7BwK0g9zYE8Waz
	8f05cSfwon6XjAbIzqRDVHBScjy8skSpQfh+yzObNjKujuuwkairg8TRe2hlx0zD
	s7+JZ/nrzu3CzsGVpRkmUbo4uvBU77HBPCqAsODcVNqZO7kprrvaMaRiQ9dUPE08
	VKHqcGHu5VG2R5WhIqVX28yLqkme2MhfVc5StvyOFNKK+Q4I+6p4x4EJQeiOu002
	7Al4MiEzioJImmt1AgGNlc0cHNvZ/dPsTaUjB8u4SbxEMsmtRYzlqSwKaIpUcSOh
	VX7xxQ==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjtj83f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 22:26:17 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921d248bf3eso38666906d6.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 14:26:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796509577; x=1797114377; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yMGL68rs4Gr71oEPlhEMg1TpDW2OQ0uOKnlvOK2X8yM=;
        b=bCbZKXedJX5q15cHHoayB1/0PLpOPhXzzipbsgIftbYog0WlOsDMkTWN3+m0Q4IliU
         SVCVTHoM+32ep1Jz24CsNr9BzNjZjc1ZNrHhsOc0yZXPhTC3YVWiQ/YPlEO9/hj9clx/
         A0/Jh5+hzOSfhlj6SfZFfd9INm/ujfSESKjoSK/o34qm532ACls5UIUZQPUcUbPwZNgU
         z9driW4KymJ0x9wMcR4HrLmCl7kvH0RHwmkb6rmNSt0EmT+zw9oBAhijAGDRLwXlp1Kv
         as7kdy+mq9tKsw/BYQ0SkFhC1O0xsyW3EqYdRXbN6gXXNX4zUyYRA+muU14oLqKH97Le
         DscQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796509577; x=1797114377;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yMGL68rs4Gr71oEPlhEMg1TpDW2OQ0uOKnlvOK2X8yM=;
        b=KA1w4mXo88bnmqkZppW+mQUroWWoM9pD/+k2QUaP/okLnRJkug0puuoA/DWuFO14qg
         YoPtJMXEbXt8H+aViNPcYLmF8JOU8LLsUAM/BTQwF6RDLHm5E6jFVYfUGGXSyParkDGY
         OXpapCUpN3DOaDrOyN4ZXdd7aSnPpsYZG0bvQ7Km02QOStouucAaqBerPG5NSvf0qxRq
         ya/NWA/7dMIK907qtZX4CC83+Y5ttZ3sRK55GQw48/vGrMtXkdRD9J7382OyyahH239N
         3u34wLUPb5r6T1vU/gaemub36dWK9bFE4FPP9FDTP6MlH2t6n+rvN/c47tqALXv+LIu+
         16DQ==
X-Forwarded-Encrypted: i=1; AL+hErFnQLShNwcRQy9S5Z4RqbShI9WTNGcs37mnJTFYYWXC297500/wgmfAO5Jf/u560oHHURieia+Cb9UeQ4Db@vger.kernel.org
X-Gm-Message-State: APuU4Z9j3++piBTYYl4ySAbqrjtJCBLrEBKZ6hQIa1Sydl65HyKCYfhO
	eIB4/1dbIu7qbpQ7nGyKivjUSI7EdCQ3ymuw0+Pkafb0AC7ciRPYOZ4UNPL/bsuoBqCewUQoL3T
	1MiqySFGPLg0XGPLa8hlyHvlp2G9r9Ndvv0vB4D4gVedjMRSjWSox3WAnwLVJi+KjOvS4
X-Gm-Gg: AZFdTZcgGq2Iusje1HSHXA5pKoYG6xfdy804GYaIXhApH1xycjXQiQd+TDjZ5zN1AMt
	zAzzVTYHSnGvqPSgvb0P6Ikk4UvUylCEUrO+Nh41zxpoy0Zbc8yhiAhtX1BrswpTJhqh1BoNDgG
	HAJEg4xsMRAFyxkjOXT5rn14OkAZSE3lp+lLOSW25on0zKrGliZE3MMsULI7WUECb4D3ySSo3Cb
	fzp95r6SBfXKKS6l5rUKa6ZXy2FsNjgA8fdJhFuTmDJzzy45YIyyImpisMnnMq4QfTf4sl0PVeN
	BKqlWhE1cdIzkcGUQJ1XJPEMHGUmnyI8yozurJ4tVKpQogLPThKquKCtC5Za2ETAjp//11C3yk9
	ZmHoXbhcYflLVPLv5wonj06DwXJmvZgufHEaotEU4MMHegjiXx7unn/g=
X-Received: by 2002:a05:620a:450f:b0:93f:6c67:152d with SMTP id af79cd13be357-94a82de1052mr999542285a.38.1796509576437;
        Sat, 05 Dec 2026 14:26:16 -0800 (PST)
X-Received: by 2002:a05:620a:450f:b0:93f:6c67:152d with SMTP id af79cd13be357-94a82de1052mr999539685a.38.1796509575906;
        Sat, 05 Dec 2026 14:26:15 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe06edeb7sm440147035e9.11.2026.12.05.14.26.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 14:26:15 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Sun, 06 Dec 2026 00:26:08 +0200
Subject: [PATCH 2/2] soc: qcom: mdt_loader: Validate metadata sizes against
 the firmware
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
Message-Id: <20261206-mdt-loader-overflow-v1-2-9bf8e7781247@oss.qualcomm.com>
References: <20261206-mdt-loader-overflow-v1-0-9bf8e7781247@oss.qualcomm.com>
In-Reply-To: <20261206-mdt-loader-overflow-v1-0-9bf8e7781247@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Andy Gross <agross@kernel.org>,
        Jeffrey Hugo <jeffrey.l.hugo@gmail.com>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2282;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=hHFTAtx4zJxpWISWQ4CMW7Fp9/QbgW/iuPTwJyNeh8w=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrFI+CGeNHZwzyry954LgS8qqbx9QHIgDBaJ9F6
 NcDwOMRK6yJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxSPggAKCRAbX0TJAJUV
 VqEXD/4mAQD6ZYUgW6FC8rxe+ARy/jswOC1ZOyS/vCWzKCyoOBQwH3fSLEOOAO9SFT8z6/KxsFS
 OKFnE6E7XYfx71yG9itOLAEguRAtgWWE765CNP7gHBUSA5r76zwzqpP5Hasx5NLrRFKt+/tpGx4
 G/rzrMRJ5+tXGlCMkuQ2pUzMVApepc/IrRQWidB/FTi7Wy37xZof9J9In+bAwhTOgSW+24+jDb9
 KhLq8xfsnmZ2qQgq+n2nS9CDVtCAAxNBGNJLRzoUGgv3xjyUBYqcRma7cRTAUQ++rn8FG9l4gJe
 NGFy/FKtafl5PawAM8Rys2c4fbEby49EJFvHQj5dC6nd4lPld4UTYTvKuKOfqUAei6NC9+EOB8Y
 TkruQTGaMfA9/hkqJb1FvKk2XdSG6OtnGvVG2gIb/VaE/VpEYbURkfP6RiMM3epNnP0Pm2rfZ4n
 0rrUeg9RBX5jzlEcFzlVl0wG8L4ZLW4A02l1v5Ug5Vm2QG+xNz6KA3uPOltJ0Sqd/Jt+pNdXSsC
 giOraODRC2tNxUtagPmK6vBU0XCJ4RNLHPOY3Xyt9e6Or9IeYh0AHXnUtQhFuCbOt5NnQH/ry3D
 HxvCR+GFzXOXtXMV9Fp8JXqsAmf1une5Cxwb+CjdBgJOaMKIn4Ezl2YFC4REZS5nKLtbbgrLBeH
 vKrMbsXfeQmCBgg==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA4OSBTYWx0ZWRfX74BJyYbwAH7G
 0ZRQrf+e6m8gd9gHVOiJmakCjAoMW7ZdK91fgjgCoEMCy2ewcZYCThd9wDLhHy0B6YpDwVvLR1j
 neHL/AbNVb25/sNdOcTxM88wRSaMj6GyoSaoTil1Ss0JQQdBby5Ymkh4c1fJXcxWbAefzshGD9l
 EOc1wH8yvb2A/rxNtDM9p+Zell5nLmcxmwlbjzwRGDlpVRkH1DLUuDrTPmCPrxHyF0kVR0cbGoM
 rbKQuOQ9bgEHqmHIFyyMwLvg1lIf82+evGsR96R8omlXOlXc6lhmR+4wqKlhuRWgAsj8fh2Vcck
 NJ9Z9K3Mw2UYvczBYvzUBFWFqO7wm9tQEaRuK1oxK1OG74mlnfecWQ4aNEWTvGNlKuxQuDIz2MV
 kN+VxOAJnQHIZBakizcr9KJgRYncTo+ajCBQz2gqk1NdkuhUAdg9gtTwS/+AWTeSGEedFUHaVaO
 ztpbR+yIr00cE8wbckQ==
X-Proofpoint-GUID: AbrLzsl8rYjJTtQsz5oCUaLp0HtlfHic
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA4OSBTYWx0ZWRfX7nSwHY1tZv5l
 gb/NHBd4r8ZRdZXcVc7fAHAsxjUjQGy93VMzZfMXPuv3oRWUpQWRV6rhsUxsfAto/zXFuQyzCKx
 q+Q8kqRzljshPaGojtYJsoA6pQ6YGnQ=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b148f89 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=CXFSfOTmuniliwQq_n8A:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-ORIG-GUID: AbrLzsl8rYjJTtQsz5oCUaLp0HtlfHic
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050089

qcom_mdt_read_metadata() copies the ELF header out of the loaded
firmware, using the p_filesz of the first program header as its size,
without checking that the firmware is actually that large. A bogus
p_filesz thus makes the memcpy() read beyond the end of the firmware
buffer.

On 32-bit platforms the size of the metadata buffer, ehdr_size +
hash_size, can also wrap around, resulting in a buffer too small for
the data copied into it. The same goes for the p_offset + hash_size
check deciding whether the hash segment is part of the loaded file,
which can let the memcpy() of the hash segment read out of bounds.

Reject ELF headers that are larger than the firmware, use size_add()
when sizing the metadata buffer and check the hash segment bounds in
64 bits.

Fixes: 498b98e93900 ("soc: qcom: mdt_loader: Support loading non-split images")
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 drivers/soc/qcom/mdt_loader.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/qcom/mdt_loader.c b/drivers/soc/qcom/mdt_loader.c
index 0009e9a03e17..b103379a4d12 100644
--- a/drivers/soc/qcom/mdt_loader.c
+++ b/drivers/soc/qcom/mdt_loader.c
@@ -201,7 +201,11 @@ void *qcom_mdt_read_metadata(const struct firmware *fw, size_t *data_len,
 	ehdr_size = phdrs[0].p_filesz;
 	hash_size = phdrs[hash_segment].p_filesz;
 
-	data = kmalloc(ehdr_size + hash_size, GFP_KERNEL);
+	/* The ELF header is always copied from the loaded file */
+	if (ehdr_size > fw->size)
+		return ERR_PTR(-EINVAL);
+
+	data = kmalloc(size_add(ehdr_size, hash_size), GFP_KERNEL);
 	if (!data)
 		return ERR_PTR(-ENOMEM);
 
@@ -212,7 +216,7 @@ void *qcom_mdt_read_metadata(const struct firmware *fw, size_t *data_len,
 		/* Firmware is split and hash is packed following the ELF header */
 		hash_offset = phdrs[0].p_filesz;
 		memcpy(data + ehdr_size, fw->data + hash_offset, hash_size);
-	} else if (phdrs[hash_segment].p_offset + hash_size <= fw->size) {
+	} else if ((u64)phdrs[hash_segment].p_offset + hash_size <= fw->size) {
 		/* Hash is in its own segment, but within the loaded file */
 		hash_offset = phdrs[hash_segment].p_offset;
 		memcpy(data + ehdr_size, fw->data + hash_offset, hash_size);

-- 
2.54.0

