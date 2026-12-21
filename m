Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859201;
	b=kyV7sbC2Vzz+cS2zuQUEyR8bjv+c0V927qYuQ9BC4dCZ8txXydyj3ERDOdxCSglqpIZb
	 KIdMkXjLF5DE6u82jIennFYShydT7WSdSaYq6APcnoMsRerXvy3IjrjjH98B1lS78ohnU
	 sWbtA+KQ74Ysi9/Vrysn4UEB5stA8zZBC53LQ8UoRfpANEbMoILdvAKR+pkYC9WbneWZS
	 bIVvG1RyleLJGjWM+KToddLTRo4eZxKfKphd2/E8KYID/2BEpfh32d2n1+8t092rhoumK
	 oRERhjVjooo4giaHiM+fVpDGgHgzmHXDikR91nFG5FBBJ9druCs0B/168y4lfPEH3NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859201;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/sQ2okXlZbwjiUahUDAspcXi/OTwxBUsEEoNs+Gr/KE=;
	b=ikandtIdAVYAVL7dEPiswjj2fpicKTooDVhmgMyYenLYZnWw6PHCmXfwztnc961xuyu0
	 rmdE18n8xOZwPRURW5PCSbIUQ3bppH2puNAAxHbwFF1jF+ldpGjfyg0Dz1fruGCgyiH8b
	 COer0pLRJRnB6inYzDNflG9ysNH6TxkHy8pTVBhFozOwG4ohbx4T+V9ToMjSancSINq2i
	 FuaNdji/v3bKgh2D3kuv7Lu5xev+/k+gh3pNefNA5IGTbpYSD3klBLAlGWyj1hl6QSoQh
	 zxQ/fgadcGic+Ee3kSd8J3cHoFIofWXwy5X0SSzNpkLcW2EWLbSxd8QRAefpqh7TLbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dxPm0adR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WzTufR0y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA50606A336
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:19:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBA50606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dxPm0adR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WzTufR0y
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV98i1036785
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:19:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/sQ2okXlZbwjiUahUDAspcXi/OTwxBUsEEoNs+Gr/KE=; b=dxPm0adRnpBA0SrU
	mg7EzzDsycwsMExEGzh1XvNGXzuFwMyMpOcbKLbdLkUx0Rz5KPDlxtwHRrLOO6gI
	g6j6a7cz+NMHblN1gvIi/oai/F+P2CLmsF77zFqKuEjWeNIkI4CkZ5CriHfcZeqr
	o70arrUJDRAUtRSrNIuNkutkstEtQVBxBPuueGTy+3KfPDYvOwI10Va6nOkV6K83
	8oZMjtlFrj+yUWtfHnTg3djsxMHF35yUNre9wS/TtCWTJ7+VANe1c6+Trqs2bfVj
	597O1jPUHGKb3oFKTdtchCtEUH+0FCgdCHTk7zmaFHiz9r9zLxtdvL0J2GJpk3OQ
	HFYcqA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rha5u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:19:59 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso4055015a91.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 05:19:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797859198; x=1798463998; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/sQ2okXlZbwjiUahUDAspcXi/OTwxBUsEEoNs+Gr/KE=;
        b=WzTufR0yv686ugaduHGl/R8NQNyUQ4Hlh8iOoWFq7KtZWWJyC6J0t+njOkT3T5kIYD
         NmEoyqSS5UYd4eNh7HaA35dVh3JyyyarYATM4jmRRsrtLfSSHqm1k3P8bHQ8LGg6XbuA
         XK3sT2LQ/dGeszqhtxaU/DcS1evYS1wssmQZljOMnD7zgLBnHAD+5Dqq5VD8jgC03hOL
         FsBedNklRQosXNdczcaagN1AFWaKiSX0SiJp1ur4azF/jJtpj06xu3wyyEDZ6wu/2Ah6
         K18jmUhlnC5251dehP7TUWLNQS/BEL37s9YJxaOQFV4l4jSdGqoxmTrgzso71Xw32qi7
         e7Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797859198; x=1798463998;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/sQ2okXlZbwjiUahUDAspcXi/OTwxBUsEEoNs+Gr/KE=;
        b=I6EcCiTCqCes7Y6wFOI0WIfJpD1OtpNxS+D9DdiaL44lCLZb0Ph7xNWU7bsqavrR2d
         kp3wfuQd8sGHitqPm00/ppQKPpir32chuRxfI7CjvB4uZxzHqNEFGUKr6C0yP7bmbAhB
         hv8pDk66Kk0q5/vobLkU+bdsrTDXV9GLul7i8ZF9DI6udpLo4FjN50uIWPqV+QrjQvHl
         bKmrWsk5dRXqUY7BdQAtjxw4yRBSHMJSX0L+BDac2J58OrMhOzLlbY0cnJoKQ9ntpdCK
         b71/T49BAzuy3F9ydrETzdcGxbJl51074LI1i9P7vYG3DDqazjWnmLpBd0QjWW2vMsUM
         deIQ==
X-Forwarded-Encrypted: i=1; AL+hErGiJ8LlK4DvdrBGfa3KgVm6TmFLrpUp6Zrmm9Kvk9bGN2NaCysi+wYh3WyRBPGInpWr5XVGX1relstKyNoK@vger.kernel.org
X-Gm-Message-State: AB4q+uGCiMe7eyLhN2pk6wRYAuRfVfo0XOMS3rYDTTgf2Mn4tyPLgWlR
	UGmwMMa8buS3olUNvb346aS8CeMLLhWqsAtIT6R/wzmY2a20+IFbrAFW4EEbXM9fnZhHUg0cuNY
	NpDH2gWhFgv8Jz1ChGOgdfs+sqswpZNj+neL75Wx0MmVp01vP/KLGs1wlWgrq7VinARMe
X-Gm-Gg: AZFdTZeVhjFeLqEQ9x/NNwYCpyADxuElzKHEl2iWXLcIgkFPCtCLE8jsU10U+tu4xWT
	rdcWPeMty4GVTuFNN6026esWx/CZHWveRayKIm41KZsA4k7OB1flRH519dZGHlUhBELnawfPd54
	XdTvZFNOQd9lHqCluTNNkY3XERiypG8eW675Ut5yk0J7Tnzh9yAlb06vRGbFdPvh8ULvOPl4woS
	/d+nYhAqV2T1GTlE1VUUh68wwGCxr2hyQnE12KRFRobIgCLKSVgYtkzx7TOkYh7qHKskxQTVUq+
	7MBUH+ul9UhqWlsFtwDwsl96fkztsqk0fJKWqaCDQwyEywvRDciEEQVZNVblv02slDLEl0kzczn
	cYR6uo18hMmYeDnHV0QOGMF4kNIl9rT5DAWIr7S+dZBvbuojntthWinzTBv1ZA0n0ZDGZYalSje
	EUCgwLbno4NAan1pepD6Fl
X-Received: by 2002:a17:90b:3887:b0:3bb:8bdf:e2fb with SMTP id 98e67ed59e1d1-3bb8bdfe527mr1974595a91.13.1797859198435;
        Mon, 21 Dec 2026 05:19:58 -0800 (PST)
X-Received: by 2002:a17:90b:3887:b0:3bb:8bdf:e2fb with SMTP id 98e67ed59e1d1-3bb8bdfe527mr1974564a91.13.1797859197963;
        Mon, 21 Dec 2026 05:19:57 -0800 (PST)
Received: from hu-vdadhani-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm11905064a91.6.2026.12.21.05.19.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:19:57 -0800 (PST)
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 18:49:31 +0530
Subject: [PATCH v8 3/3] MAINTAINERS: Add maintainer for Qualcomm's I3C
 controller driver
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
Message-Id: <20261221-i3c-qcom-geni-sdr-mode-support-v8-3-592e26a7bb26@oss.qualcomm.com>
References: <20261221-i3c-qcom-geni-sdr-mode-support-v8-0-592e26a7bb26@oss.qualcomm.com>
In-Reply-To: <20261221-i3c-qcom-geni-sdr-mode-support-v8-0-592e26a7bb26@oss.qualcomm.com>
To: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>,
        Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, linux-i3c@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797859179; l=1160;
 i=viken.dadhaniya@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=HI8C5XfkRlKeQAqMnrZVxsKQPmAwF+zm7gTnExYrX64=;
 b=h5+dN30RkFmk1kYycjl8miAy0FZfBPvsJxuAWxbUEGMyx1nkuxcgtp9IIONxSOLP6jU8g6wII
 I0Hd8TaplW6DYvKS+8eMdGQUkp8gGHXh4K0wm3yL91Z/+t5cjEt1Woo
X-Developer-Key: i=viken.dadhaniya@oss.qualcomm.com; a=ed25519;
 pk=C39f+LOIGhh/02LQpT46TsUSXRvBn9qXC8Xb26KJ44Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX4IuZijvlvr2B
 LzTTNdz7Cmp3DmW8sFykVgyhEE9JJIvdDoJ0Y1xyTvnjsIk+pUBe4VBRR5c6MI5eOdRzh1AvQ5B
 GDzPzSYHXxnx2+6HfXNb0+6dmIdq/GchqPxHmKPZigMian8svnDkjTYv0iOq+KhsR3O736tTMvU
 gVswOkgjQ2RJ9NA3nLzWhIau4Mykj8vsAJwMtbSiDrhvZS+oDdnZgRZWFMCPp7q/gq+SynSo6lD
 KcxThmRYM4wk8nRmWFKANu3aU8bZR05U5A30iC6bAbFfFRas4VsnMu3XhRc4p0BeKcGSNoeC6bR
 JB4qQxZCtcCM5+R3rx9nTmpYUFX4SCWnQLBwcQ0FccCKYV3KO46XokGHA1o56kvsW3HElefke30
 KyayMynVWo2DIO/pYM8XVajXy+ZqJtTfggMkNUJzqqs6GWS2CG1uKd1YXOV8m1RgCRJYfC7MB0w
 XHGIeP2KHQE3nu4ZUTw==
X-Proofpoint-GUID: e0L6m3iOqlnwWxWR8EgxsIYaAWBXd8Cn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfXzvp0D6g2xRBM
 LxAWYWXeeCYqNO9KQtmxzPB/y2DrM6tREg98WRLHI29P0YW3C9iZU5oqna3PE3QucH5es9AP76q
 KCYYEEubt4wZ6SQuIOmaOogrkcFJYFg=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b29277f cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=JfrnYn6hAAAA:8 a=VwQbUJbxAAAA:8 a=LDBv8-xUAAAA:8
 a=yC-0_ovQAAAA:8 a=tiOelxa7q5ZmzYUgxBwA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=1CNFftbPRP8L7MoqJWF3:22 a=DZeXCJrVpAJBw65Qk4Ds:22
X-Proofpoint-ORIG-GUID: e0L6m3iOqlnwWxWR8EgxsIYaAWBXd8Cn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

From: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>

Add a new entry for the I3C QCOM GENI driver to the MAINTAINERS file.
This entry includes the maintainer's name and contact information,
ensuring proper maintainership and communication for the new driver.

Signed-off-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
---
 MAINTAINERS | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 006c0f8075d1..34f072e03182 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12904,6 +12904,14 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/i3c/cdns,i3c-master.yaml
 F:	drivers/i3c/master/i3c-master-cdns.c
 
+I3C DRIVER FOR QUALCOMM GENI CONTROLLER IP
+M:	Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
+L:	linux-i3c@lists.infradead.org (moderated for non-subscribers)
+L:	linux-arm-msm@vger.kernel.org
+S:	Supported
+F:	Documentation/devicetree/bindings/i3c/qcom,geni-i3c.yaml
+F:	drivers/i3c/master/i3c-qcom-geni.c
+
 I3C DRIVER FOR RENESAS
 M:	Wolfram Sang <wsa+renesas@sang-engineering.com>
 M:	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

-- 
2.34.1

