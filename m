Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216509;
	b=PvC1A1O6VPesuAVLY2NGgDaqHIQ4l4X1tLGSxXYLguUWzTYsid8SNBVFWpKWvnz1G0RZ
	 fhjc6aUZwtjObUSeFe5zQbX2HponZeyEMpdMZRzHvLjuXBbvBwsSuqoebMufd2cSvbFKx
	 DErLREVYNvnPLkbzll55rJvIZELnj9wfP1GlySYs4k9lX0mLlTcngh0rMOPxYXA1Sxo5d
	 KTEd01rk5AFcZHegMm2AqH+k2KAdOGUkFiaWedZ86vkvFEdsc3aL2MNOe4Pl+g04hPTuc
	 355PFj1FPN/emH2bMSi5NFnrwPcIubTIpuXN4cDpDytQOf+dlNXEXjg+n1KVAJY9FzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216509;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=h3Vl2Z2yhMXgBWdpH+xE7qE9/mRzx0qU897jDMo5+lM=;
	b=LZMRNSNreQNCg9vtzKpGGCHi5b00gw36rtW7J9ZfRZj+V8sLRyEJ2OVYAlKd0dpS+ZqD
	 yJsm1anxAB+KUrlz6y4PnTpniZZE/yc5sskMXKk4nRib7xO4+ETaYpkHj/swFYfvmRzn7
	 +n5aZEgTieScnqiIuLJfTL2ZkX6yykd8ppHwGHJBkYxchdCNYJDp6atVtA+BSBRD3dV2H
	 oqlxPhSxpvI8qdGU3Bu4VE9wfTp9MelK1atJTbl3y8XtdLoxBiqOOtQ7v8CUTTJAH940d
	 j4DbNwK7WPcstNU4xwYgFrIJUTpAS/NMN5V916cQGStmf9QaNmsq5R0AmPrATJi86qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oAYEe5y6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eJuD9tVP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2B67606A329
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 13:01:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2B67606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oAYEe5y6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eJuD9tVP
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2Bs4Vr1545302
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 13:01:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=h3Vl2Z2yhMXgBWdpH+xE7qE9/mRzx0qU897
	jDMo5+lM=; b=oAYEe5y6lZTJ0v8go/JWxP2J71U1F8aSDcNtNNfL9D50DmoJn9x
	OxAtiioPP8oWEyE5eB3z5e6xHgfAl1F/A3oUeYjzio02ayHqQA1Nd1V5zk5aKJ67
	fHk/juWce4kRBjogLo9/BLVMVvIJ9EQZpJv3/ZrWfLATIl0c+1wvezQz6yqP0Ebd
	TGymO6jnGsLNqAExyAGqA81eWj+uYtk4pPOx4yOhta+UgMpxgWkCx5RbpAwRKmD0
	i7TOqrBWTVxZGxghC2VqIZlNOiVehS3XhZQGb0l0zjpN7YZPUMhcymPmHMoW2Ntn
	Fl5h+OCsUUuLHycUCSv3wL4ZDG+GPCQGYEQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jajuq081w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 13:01:47 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdd77f53db5so6502880a12.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 05:01:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796216506; x=1796821306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h3Vl2Z2yhMXgBWdpH+xE7qE9/mRzx0qU897jDMo5+lM=;
        b=eJuD9tVPXpAcxAUAIYxWLxqjZJC0mxLhMONXoxfr83UQpr+BQUl9aYW2QWy1trkHGl
         TpuOpjFJ6NVZXr6QKlA3D4pdHGCLXUuX8wNMxniXBTY53QtEUiss7AhHWhg066LHqIye
         kIMMHlUXrPDAY1bCqJeA8AfUK1M9v4/mQSuzF46RZsbQPG/A9p/TUbBQY65ZY6WaJOpA
         is3d+ooxjElZ5vCXaiaHyhRRlH4NjyazJWCJxHDAyVeQsJGKHvtGVbliS7eq7VR/NrBG
         MRn0CWfmzitbMbGtB/ZIkURJHITMHHkSLOkcHNWC/gV4sOa3bBSska3/aJ+ZpMnkQ5VV
         PzDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796216506; x=1796821306;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h3Vl2Z2yhMXgBWdpH+xE7qE9/mRzx0qU897jDMo5+lM=;
        b=n0Wenvkz0QY+4dpfKczKQl/SB/T/vzzei3mvd8oEK8pswxGRTWPx/P2Ozb6bYMXPl1
         2giZ3/Th0m026BIMe1I8KJmV1LMAWAshAL1wxkRXd8ZCCSqEGKB7InhQnTpNU6qtwQqv
         quYHrHZktAXLbnrpBbl4UED8u4bFc/KcZAbzEsyoEvRXk2RTgMsmlkoC1mdGkua8GN8Y
         h63Ncsgjnr0gSxj1lpTz8TA2hsUo5LxWz/R3JjpFGQYcU7djKudu2uClfcOOevewi2PS
         3s4L39SFBSKIBUSYuLEj0YU5AScUoiNvJxWzhy3r6BpmoGMUQtf2KlGZRKEMTRrKU3q0
         O6HA==
X-Gm-Message-State: APuU4Z8DEcLNZHHEM6aCPtooxoxpbCr9Kmsqz+iARrwRp3S5XtPaAjqc
	rztTlbOnI7urgaK52cQO8FaHLgEf8DOMW17tfW3VHA9VpWqmilRLOs68N6ZNdoIPDmfUn3GTHXC
	G6RxJnMnJW0uJIgY847Gi3MakCq3AoCOuhHd60vwHhJPfCXybsC4fOaBrbbXDy37umuFQ
X-Gm-Gg: AZFdTZeY4mmX9dKP0L405c4PoiujmOdv6CgtVFkxdSJNWiw/X6CQCwjhGb8Mthr9oki
	be0jwxDF6z1boyk5Uv+AePDfCNyfDX1NcuvcW2Yat88LJV/07JXglrdHIIYnOriPH9BACFyYWP0
	Z5X/2v6xuZjmFWOQaQNPefh/ymlJVzX5kWwSq89k/4e8ymUOCs269D//qEZ0StbnMv9FsJLixbb
	c4w5dnDBHrx9S6McMRtdlS5H+TGVMu3ThD/445TB6jTLui1pOPLTnAgr1yhr5YSGblot4K0dPEg
	fTolaQK3CTthuoMb4egNm3Xf74u+K0cLBGYXLDDVvwNMHpm9HnsYFbhqK1SjETTwPVzEYaoV0of
	xVZkVsWioKCRu47e4aUlWRpi8JVmwMHYvgofIGqDSCCqSoPtCzIG6S+NLggXVa9PpM9RL5a82uD
	9z49bbYI+9uSQee3pS4lzPMKDl+I18FVKa6g5lp/h0BTzLmCKs8UpgwJw=
X-Received: by 2002:a05:6a21:8201:b0:3f5:ef59:3aaa with SMTP id adf61e73a8af0-4014ae81ebbmr47023372637.16.1796216505809;
        Wed, 02 Dec 2026 05:01:45 -0800 (PST)
X-Received: by 2002:a05:6a21:8201:b0:3f5:ef59:3aaa with SMTP id adf61e73a8af0-4014ae81ebbmr47023247637.16.1796216504577;
        Wed, 02 Dec 2026 05:01:44 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfebdbasm21976705a12.13.2026.12.02.05.01.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:01:44 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: [PATCH v2] dt-bindings: i2c: qcom,sa8255p-geni-i2c: Add compatible for Seca
Date: Wed,  2 Dec 2026 18:31:39 +0530
Message-ID: <ad89d2a93fff098d7e87be7c8d978adf02538b86.1796216499.git.yadu.mg@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=B8QsQ+tM c=1 sm=1 tr=0 ts=6b1016bb cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lHObh2IfMKzVuqTG74EA:9 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MSBTYWx0ZWRfX9k0CLkdF5EBV
 0gbVk11O0l9Qsge7gXWEnRh8s0ZAZweqfxPVD2VotWZRH85qCeWs4QtpoHnL5PC4EWHhS9yVex6
 dsBDEZiCzJ9H4UGlomX5S0rUa/TmnYU=
X-Proofpoint-ORIG-GUID: -_OD3Q8SifHxpTbzc1hE5X5LPAXb43MT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MSBTYWx0ZWRfXz2L0e9RFhz3t
 rMGob53/K2cQ29oIOWZNpjdwv3QdR/HQ5Gs8VTjGnc+3lxCZn5PvkoCupTl9WSQM4Bo6NeMBbiz
 wmdFwGXVZ7Nrces4Ho3ow0pC9xmccfhNWChrxLGqvXlRodYCD1+T8zrugRZx4jF4KMTCImGpcBI
 /p8O8BD8T2NWkQsK3kP6Y2L8w+djrJJEgOnTE5hw+npmvhYNd90XWPUci587y6GbdPBaiZ/FsUi
 1IJJm5QJKUp2aZ5XuHnN1Ig0Xr2d4II/KwhqH0G6UoQ44ih+kX+6quWi7P7UKnyS4faJBQrQM6T
 RJ9br0WJTTOZuU9UDdEYPPfA8/K1yy3n0bjGiq1MHzfjZ3IEvqKdCVt6AtP9Z4/c/FE7uS+48DB
 ZUB3XOKmIIeGPJMTvIuo3ebXAyXt1tktcJ/UyLNWuon8L694IKQViKcGluIdtOP7fJxTWGcIxJn
 weHECdsg1kNf9O32FAg==
X-Proofpoint-GUID: -_OD3Q8SifHxpTbzc1hE5X5LPAXb43MT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0 suspectscore=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020051

Document QUP GENI I2C controller on Qualcomm Seca SoC which is
compatible with the SA8255P controller.

On the Seca automotive (SecaAU) variant this controller is managed by
firmware over SCMI, so it uses the qcom,secaau- prefix. Blocks managed
by Linux on Seca use the qcom,seca- prefix.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC.

The Seca SoC device tree using this compatible will be posted
separately, once the bindings are in place.

Changes in v2:
- Fold the new compatible into an enum with the SA8797P entry
  (Krzysztof, Sashiko)
- Use the qcom,sa8255p-geni-i2c subject prefix
- Explain the qcom,secaau- prefix in the commit message (Sashiko)

v1: https://lore.kernel.org/r/0439e03884c02c9edbec89132b526aaf8f54ae23.1795517696.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.
---
 .../devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml        | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml b/Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml
index 04caf622b3ba..ffa2e85be59d 100644
--- a/Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml
+++ b/Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml
@@ -14,7 +14,9 @@ properties:
     oneOf:
       - const: qcom,sa8255p-geni-i2c
       - items:
-          - const: qcom,sa8797p-geni-i2c
+          - enum:
+              - qcom,sa8797p-geni-i2c
+              - qcom,secaau-geni-i2c
           - const: qcom,sa8255p-geni-i2c
 
   reg:

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

