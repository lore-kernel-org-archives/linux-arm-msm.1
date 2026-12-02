Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214133;
	b=kdMSfilmBsQjqHUyB6dEXuCmUIwG9YkpU6nPYVVGoM4rRFljjGJPh5dx/h1RFwuHqrav
	 zZ9Rhl4BZa/Cgnm5uIDrNC3M1x/t/5sU/kwdpfFZaymYEq0B72kMiqIRCJAt+iTfLatNy
	 JcgkXuvZhD0nEvOyAjstDlNdu7wgntRtohFEAfrB3IXxj2D5iupkNWj103O2OzJS32nxQ
	 cioIs/NOL4cc1aGeGG5r8yYomQSil8GuUS4SG2T/v33b2S8adQhwoCCHW7lA0AVkJhy2H
	 o2d4Ajo6K8xuzgIw2AXcE5aLYUee4mbQ2S7a0yn+yMUhsY+ry8lABrD7TOdkli6BapA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214133;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=f7+P6j0haNK2e91fzlUh1cTIAt4CqPV+7lH/ShZmLZ8=;
	b=n4XpZ2jqtMeR1/sFfcKjmvbk+mZeZStP3xYT3l0kD9/6FAZJ98StSb3IhnuhVgk2Hth8
	 tVa+++K1J1ghBvvcpmC8le4sLGE3ic0lI7vIRowIg60Ra5xjclBT7RfJAmd9j30UDyLcO
	 3u9tAWH4kVqS+biYa6vujafOmz4B8AogbEKymWuXwULw89UFBxnxkWqUkW3kMcTt/6AZ5
	 l2MvF6dkKtThaDEGCOUfBqjSFIBhGWCTxkXQr8TAi8wmziXzGcOTrR/b+wjDgGgfqmiE0
	 KvibJ1kJ6nNPSO93dOj08sGvpa0WOsto4+CULPgeNxs1dJEsnvS9BVbHIgaxym6WS6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i3JLyCAS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="gZxKE/VH";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE97E606A322
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 12:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE97E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i3JLyCAS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gZxKE/VH
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BrItd3684733
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 12:22:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=f7+P6j0haNK2e91fzlUh1cTIAt4CqPV+7lH
	/ShZmLZ8=; b=i3JLyCAS18+Pn0s+y0Cf9ZU4kga8E1+64rzPK9T07llKTWzp8Vw
	OiR29lHVo86+jajT9QQSbvyFcb/qjN4wZo5T+aE/hljESIokrBRCKgWp/DlrVAxQ
	clFgd6nKfm5ErR0e0zIPhadwPU7wrVNuINPcZvUlpTg08/U4xiq1tjXtE5WQxh6+
	x9HRg3j+tN8FC8rPX8PQZAa+LqIw1JvbiGevTTvrmtA9BrXr5QMQIDjLt1WOqd1G
	RknoYCeQOzvXuGVlkqRslAukM52fZRcojiet6BEAPwzWNXv6SqGYaLt670MbOKy0
	p6g4cGqiAqjwworsgMxmAczn9b7ZOCIGzdQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1bhfy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 12:22:11 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cde75c957a7so7900334a12.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 04:22:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796214131; x=1796818931; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f7+P6j0haNK2e91fzlUh1cTIAt4CqPV+7lH/ShZmLZ8=;
        b=gZxKE/VHclNpDIobglaD/m5oUpblHeThDWcHWJMdiLaqnL/H/KItzkHxF8TWIMC+vy
         Z9j81Z8TVUy8/MVq2fyG6X1E0/SbDdVgAuZeJy9tSlbZGIse1VR1z7RVtyTJjV2HEO71
         gx02v2CWvT8R5pbINCHEmQyXXVsASyTr3CKb+IkIki/lSiwWGU7FctubFKKgI84A2ZQQ
         sBE059+lx5OPbd8WRYnLI4Pfw1CThpODfHLhYo4KVCtC4YHatVW1XcVLQFx22Xnm9swO
         kx9uZrtw9aa1S5e0W2mQV4UJXmbBn1lj2baC/RT3PwGuSYsAjUCNoI2EwNeZYayhzfKp
         xyzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796214131; x=1796818931;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f7+P6j0haNK2e91fzlUh1cTIAt4CqPV+7lH/ShZmLZ8=;
        b=oi4uTKRgngsxZhQk1gkVddeeaml+mIJVPt7JHxzBHeDXnLGP6dXWQ+5Q6EkgM2iHOn
         x4EveAHASga8dZcwHhZKFUAi90oqJ3qqGkQ6M9FeEBucS9U7gogYKb6RkfqbcMGpprmF
         LrBFicE8ApJ3SATzEC7Dqmer6rmA5zuBeOTAKgcbsO250DFRCuWI0oyQh88WjFcefP5r
         462CM01Andkt8j94/XZXhWwBp5G8NuRu1kqTTrjef2PLYF5lq4/72fxx8XaFkJoeO7Uq
         DRWFdLCjbWppvl7dq7ML64CJ2RfkePxXVnF9/mXPDi1hjtEAT1vSLbhoIAxRLUE+yEKO
         61mw==
X-Gm-Message-State: APuU4Z+Zis0GNeSnKY5mnJ9N8Z+nPjyusxLfV1HELdqNAaHCdtkmihIS
	BwaIu7iAejpBXFbJMtYU2L7upS0xI9wQHvoaiCzk0vzjvq+OAzmXvPvv0QuEqW4ZJ1R4hYSOR//
	HUXF1fHe9YdSTQ8Vgs7i9m0C4vwajqO7d7afccjV9J99Bc60LE/f7QEJeKhWxWW7C//s1
X-Gm-Gg: AZFdTZfut0a1aVNafUBWxM5cLIY3u0T8JV54xyuQuHe3vmP5FqTjatwZWge/0IuoPJX
	O1Sd+zteeDAHVsRvL/xHZCpMheppy1N6hqd7iVzrH0lysQjBUC1kh4YdfLvNrS4H4ARpaY6QmvJ
	/qpP4CkVNSoP7D0MHpF6gZ26obTc9JYpRfnQu8Y3n++x+WC3DdWnbdMnbR8biXNy5QwP2mb8Mfc
	Y3uNaPjiXYKcGBG8LHUIPlm5nalNgj/usaN54x8xtYkNHuikZsmJKcPxQ6qpkaX0DFitX5/NoHx
	l6crI1ndylFvULLzBLQEAX/ZE1ofp44V3LLOqOF3iKYTq4wZz3n+ugjpr10+0+FaZgYMG/LsKaW
	etoUYX3JK+iiFaYp/0zYCcS78kbXK5d1VAAeBOEKhihCLFH14tCInwYAuLWAvBqljjnTdP3KzUH
	MN9ZNNRghsps3gWfTqcYYls4yr1Fl1mhg4bFYoDOeHwTZKDJPY2VsLDjRL
X-Received: by 2002:a17:90b:2f8f:b0:3a0:d82b:237b with SMTP id 98e67ed59e1d1-3b41c938926mr26725933a91.25.1796214130509;
        Wed, 02 Dec 2026 04:22:10 -0800 (PST)
X-Received: by 2002:a17:90b:2f8f:b0:3a0:d82b:237b with SMTP id 98e67ed59e1d1-3b41c938926mr26725918a91.25.1796214130045;
        Wed, 02 Dec 2026 04:22:10 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0b52dsm67248260a91.5.2026.12.02.04.22.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:22:09 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: [PATCH v2] dt-bindings: interrupt-controller: qcom,pdc: Document Seca PDC
Date: Wed,  2 Dec 2026 17:52:04 +0530
Message-ID: <c0abcd9333f66bc8a61126bf450f808e69354fb3.1796214124.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-GUID: 4Decyb9oz6x41zsLTnQNs7kvOYTezNsl
X-Proofpoint-ORIG-GUID: 4Decyb9oz6x41zsLTnQNs7kvOYTezNsl
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b100d73 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lHObh2IfMKzVuqTG74EA:9 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0OSBTYWx0ZWRfX22yEhQ4EovU8
 006D2ZJWx0YwdXLjHdnTZnrZ9ihv0sJ3xEupIFn88Qi/UpRz117gGwOWxexfhOP3SDXgEuHDjDm
 CbqoWdl0N19Lg24ahhLNgRjIjNokQKtVKuXtTyrCQYZDQV3bk7iRw1azYZlOHYMI8ZrYpgszVcU
 M72excQJASBqMZK5R3hk8uBTyxlvCp0dysyP+Kkh7Lsz2QOHJJH5d5TH78rs6VXp8UHjrwVbTQY
 9ngejAAI+fSgxnts5iueRO35aY8h4GRO4whtNpUHMyQeqvK3j6uNEbl1mVckucVGzYJNXDHDduc
 v/QTVESi9yKHQGCehFMkZ3UNM0jQ//Vusw+WNGh6lEYTesbaNa0kQ0g69iAMkGifs7GvSRd9j03
 Mjj0XlXmYQJYiyyXT+OA/VbwRnX8DfRP1mgmdMlCOW7lPSZ/Y4969ki7L/J8qC79TfbI3Awa8Gx
 jBZr3B0s5BajPs2YUgQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0OSBTYWx0ZWRfX/+5HMAzBcm3K
 0QlDPo3AJkURlLWlZkiQoMCQK+EBuxsZELEG89JzHfFjL2Dj/1hFN63gMKLEzqCuBx2CA2tiTOS
 O0ZuE0QtQT6ivArjlr3HMn5y/xWLCPg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020049

Add qcom,seca-pdc compatible string for the Power Domain Controller
in Qualcomm Seca SoC.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC.

The Seca SoC device tree using this compatible will be posted
separately, once the bindings are in place.

Changes in v2:
- Use the qcom,pdc subject prefix

v1: https://lore.kernel.org/r/69d22406d920bb2ca437604092b22648fc14384e.1795517650.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.
---
 .../devicetree/bindings/interrupt-controller/qcom,pdc.yaml       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
index 8401d3b48e0f..e6ff08a4e979 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
@@ -49,6 +49,7 @@ properties:
           - qcom,sdx55-pdc
           - qcom,sdx65-pdc
           - qcom,sdx75-pdc
+          - qcom,seca-pdc
           - qcom,sm4450-pdc
           - qcom,sm6350-pdc
           - qcom,sm7250-pdc

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

