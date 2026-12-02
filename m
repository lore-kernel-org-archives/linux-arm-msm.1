Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796218524;
	b=eXncWnUC87QkFPmipW5JIpJprhyonla8bHuCzeiG+gD6t8rvkTCQ9U9IoKjKyaFnmIk6
	 zdq9KZTmy7WZrn1TyD1XRsJ0NF2H8Ji7yaTbr47Bs5aAm4Hhv+2vPA/kcvP0dwKtIsSR4
	 Eqhe3amNLiJak3Cu0aLC4f1lVWTdY8zhaDdJVYgtbHZCyE8EsBs6M7ks6gHgGr9VIlWqF
	 YeDhHjCKrZhScfbzKL9D2eBLKAMHjsIOJ2VCcJVJj3uNmeie9jKkqlM05U0tLTLKh4M+n
	 Lf4FOaX4ok5DMzTBLyRQMLcOJJqG7rAutBRNUQdoMjq+IF09x7voqFwkTjekR0BzFAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218524;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6jcCTAx7v5CN/gpJIn5PXY6sGK0FVCL8juhu2mjHNJo=;
	b=Rndv1GYpg2x4qNFB8kQ8tdYSaV8csXibMVC7NWnvrmXolZcGsixmyZz5xf4wOZGAMaPG
	 DyrU7ugX7Pwg19ZoKtRZRepJ5cINP5LcpcJvvdcjtM5oEQim4GhlVIT44HCBjVP6asOzb
	 gyaji3Rtk/xPvEYcu6gqdGg+mKhj6sYK1vSezCO+ZIIrH4MDPaKKXLZEv9Qw4DVyXEuU8
	 EYxpGO+YaFARvsng7HxyaVNCJwyjmmgCCn7HiDahRBpebtTu4mLATjsQ9bWZwT/402sws
	 Yu/Bz4YI1gENwAqIoJ5TxnhyFYnFjdu6KPdfUcFLoZu+sFe75bs+2dDMl06loL1UzTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d9Z15W2g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="F/2hA3DA";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E649606A32E
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 13:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E649606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d9Z15W2g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F/2hA3DA
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2CAevh361318
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 13:35:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=6jcCTAx7v5CN/gpJIn5PXY6sGK0FVCL8juh
	u2mjHNJo=; b=d9Z15W2gr8ojR1nzXZP97ml7L5Ufw7igWlYG8mYCGBqa5K9GRCZ
	ks9L6zyFxctFoZqm7zI2jYq881dfqDBBPZY8V4xGOReQjCrjAUZYf0L9KWMkoWSl
	VaQ3bDo7hwF2IHD7ZndNFzrxHPoalw8TXd/zHwhMPWXP7xhE6JrImHJCD4Z+PY+E
	1zzlZ26UWo3kD4uic9yYYNvXNeLKL9c1oIKIgm1ePAnjNhkdTBleSAnR6NyOevAH
	ZIiMGRmNsTHewHKnlC5q1VT4Z9864kB4dCmNgZeyE0f80nHuHiksNpOjzYrPRPR0
	JeBctXvShSXcRma/MoVFL27gb5HuCGlKMHw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jak3y09vj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 13:35:22 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-947a607ec40so1369095585a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 05:35:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796218521; x=1796823321; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6jcCTAx7v5CN/gpJIn5PXY6sGK0FVCL8juhu2mjHNJo=;
        b=F/2hA3DAtTcLw6jwoyE8HrcRuUsUenYBoUTGYaMfAne5V5WHKrS77+0vpZ8gWKIdtj
         KyepgjasKN1gnnypdhcuZLq/UnlWo5lxkg3pEUaPfbmw19dJNRD09mwMYDcCl1YmFZvb
         BE8gfDbni3Lb/C+E9cFjpNWcgOb8iuqBu21Lmr0fHROMh4qbhuSklO6bcg5xg+zdaHtM
         HtNgSyVv6HLrijoelIANLnIx3qWktxTnr26laXoZY1QQ1FiKZAdmP4jNtMOa2jDEfdtW
         PGTEJzI+6ByIRUstApgZa51gJ6mQtwpmFk2dYlro3Hr9a763uVLb5JJjMEUDRb8GKAYP
         ding==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796218521; x=1796823321;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6jcCTAx7v5CN/gpJIn5PXY6sGK0FVCL8juhu2mjHNJo=;
        b=LFx6TlMg/KJIrdbTtElXeNtOcMuexXC6zd095WnVQoSP+T/54JdqzbkQFwwe2JN55j
         PzzRkd6NVtA/QDzvj7hK1KYteyD+svglw7SHM130ficRa55Ub3zjfnbombJiqKUQ0L3D
         OhczYmbsAGPBFcJtsw7JEmv0ZtR+kJXHfkjuQ/GUoCscBePBrV1Ue3h21So3THluFqEB
         EbimVwyYQZNMan6sDXr66K53Il1uvHBdr+Cspvz1HDUqMwcZjSEY/qn5K3N0Qo+UnysI
         tHg6P7mTrovSoyZAya0shXZurc9FE/gxzDdRXDKtovj/aRAU9zH7JboExTgTe7plpckI
         m4dA==
X-Gm-Message-State: APuU4Z9bCTTqjkXxngyoahn2JyOYJ+FHK2CYZbZZUxpkkaUolQ2qizyK
	KCAyfZ+4P9Tf20IMsW07zQ/JXvVHvCIegmEHTrGJGkLgqWiSe+rARJMEfYTFXi8htLm8+Lmm34O
	lY94rAtg5eJAvclffHvGHDRt/Rpc1plWc2qSzjvP8B+vZ6RlgdxlbLuHa+0zfmGgIl3LE
X-Gm-Gg: AZFdTZdxGXEwruFPpGxKjqL7uupTpaWuR/zbzH3in57oPbkL+9gGekBPbw67Z3UwLek
	K8pBlf6ZzmWaLkoXYLEwBBVHaR1UlN5Jd1ovbiEcR+DLqoEmLKewxqHsSCeZJ7lChL5poJGKqG3
	hZ53jhz3DIw3LdnsQvGYiZXktIgr7+d0zZp4ypqdEZqG3Tjt4KTrfHsR0StVQad6pqtITDeEo7d
	+lWu0He7xL+17LL4+PN2Y6ZE/kh/FAZzCuchNXirUhLmS/ls+7cHziHO5n/Qmy3cj8Abtyzjybg
	SGHU3ySjUvEC686nXMe8LtTnu4b7mvYQN1DeTBP6uKNLJc3zeGseCX/fDX9LUtmF+I7036QsYU0
	bvlH6NZLLhLc6CKYbdnCYOC1iEeSkB0JUAtgVW7NbxpA2x+SNrftv2kk3VvpxNuDvzutwFJHrj6
	zEP3OrbT4HIeOzLIQTNWeF5HJQvBBPb9Wf3GvPoc5iahQACbN23mEr06o=
X-Received: by 2002:a05:620a:6482:b0:949:35ae:6458 with SMTP id af79cd13be357-949bab0c169mr7838548885a.43.1796218521328;
        Wed, 02 Dec 2026 05:35:21 -0800 (PST)
X-Received: by 2002:a05:620a:6482:b0:949:35ae:6458 with SMTP id af79cd13be357-949bab0c169mr7838542685a.43.1796218520790;
        Wed, 02 Dec 2026 05:35:20 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a55f9f41csm438047085a.1.2026.12.02.05.35.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:35:20 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, devicetree@vger.kernel.org
Subject: [PATCH v2] dt-bindings: serial: Add compatible for Qualcomm Seca SoC
Date: Wed,  2 Dec 2026 19:05:13 +0530
Message-ID: <d41a6a0104cc10d450c23ab5790c009b940044fb.1796218513.git.yadu.mg@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: RL3tauOalcgcd6GAn5PsTPADoEr5jYVA
X-Authority-Analysis: v=2.4 cv=NPdAaE6g c=1 sm=1 tr=0 ts=6b101e9a cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=KiTKUbYwaCXuUAD60eIA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MyBTYWx0ZWRfX6aM+3UmRxu0y
 4PhpWzj9b5mE3LkdOD9xmojK1DygfEoNwJFD5cy/eT0nBpTfx82NX5kgUflLOEyChhjiuJl7v0i
 /OCQSXlxoWy3O5iYsFDR86JzJSwQh9HBaMfqneDOnS8S2OggaIOW1BxeStN86oawLDYZ+kXCkkZ
 48AfHpj0k2dx+1H2fkdco5GzoTnCQi/dWUF7yzU2+Zh48Unf204F7BSUmhl9d3meQN6ZS55g7XM
 xn0c6mLlYQVh78jsZEWG4JdApbv5x8XL+E/AT3ekXQV/J4Z7dPRitB1UkKyJ1rCP9PeX2BFpqx3
 POs70kaQCIw7buavppI6THyPtXecq/5LtjDDtPBwy1qkD3JEsrTnbHMF9Vw5o44I5HTRt+akikL
 Tngz1DXMX9lAZphf6d6QlFJLtx2aR97wJRmjoHCbMEXooQvj1KdkgEorvvfS+xqUvtaKaSKfHsZ
 vfQi5ec+JRQaWc1LIWQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MyBTYWx0ZWRfX6r4n1QlKaI62
 IcPaDMPaZzHfyBn48CdzIUoN6Ffy32x6cI9SGQIhYxi3vCds9CfoQ8GDcDxkxv4uf6IXVA0d9vX
 hOi6/mGXRgCyFbeOnhvuC03N8fZlJR8=
X-Proofpoint-GUID: RL3tauOalcgcd6GAn5PsTPADoEr5jYVA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020053

Document QUP GENI UART controller on Qualcomm Seca SoC which is
compatible with the SA8255P controller.

On the Seca automotive (SecaAU) variant this controller is managed by
firmware over SCMI, so it uses the qcom,secaau- prefix. Blocks managed
by Linux on Seca use the qcom,seca- prefix.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC.

The Seca SoC device tree using these compatibles will be posted
separately, once the bindings are in place.

Changes in v2:
- Fold the new compatibles into enums with the SA8797P entries
  (Krzysztof, Sashiko)
- Explain the qcom,secaau- prefix in the commit message (Sashiko)

v1: https://lore.kernel.org/r/9ec98ffd6cec85ad77738128329ec77777a1f69d.1795517676.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.
---
 .../bindings/serial/qcom,sa8255p-geni-uart.yaml           | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml b/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
index 8496f822dfa5..89fcddbd6adf 100644
--- a/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
@@ -19,10 +19,14 @@ properties:
           - qcom,sa8255p-geni-uart
           - qcom,sa8255p-geni-debug-uart
       - items:
-          - const: qcom,sa8797p-geni-uart
+          - enum:
+              - qcom,sa8797p-geni-uart
+              - qcom,secaau-geni-uart
           - const: qcom,sa8255p-geni-uart
       - items:
-          - const: qcom,sa8797p-geni-debug-uart
+          - enum:
+              - qcom,sa8797p-geni-debug-uart
+              - qcom,secaau-geni-debug-uart
           - const: qcom,sa8255p-geni-debug-uart
 
   reg:

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

