Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994043;
	b=HF8JjXfzIVBPzHo36u194WYe2WOcw6syOvjotsUAf+HE2RA15RVcj5r5gEgup6RZiNnG
	 4PnDo1Ca3HIot9s+wHL3zY2zaXO/+xgoXKjFOSqv7keaOM+RaXJUoskrFST59dPSOWgWS
	 CMLUgaTy5RumCu3/2DgRtikBpuJjoQXUSKlkp4Sl8s79UzF3NdkBddnE3iMS3ryFQ0Q7k
	 tEJRnu7Ar+/KdHawqo3ZgwH6c9hYh+PAOzthtvpQXea5Q/qx1o5vLCnibr5T7fcfQ15AG
	 OUO7tr1eWBt/4xaRb2EA2XXeK29K/tvBOh56OgLbb7QSCnkJCgjdYNZcUgu6HRSRmiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994043;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TYUf37h6hFN3qXn4whyyhQqrB7qrpKu460SJBsg+/CE=;
	b=hol96fOp/pM+8QmmAjjGuFSJggCwEVL3dhuBBhsBqE3Xk3lE4qFj53qje80snV2y6Xjl
	 dUnK1MJnshx8D0n16KtpZs2qKPNQHsiXsP6NwaleDSeycA+0YPTw0GAn9bKwX1ArGwKsh
	 6/hTW8D32OJYvq40MWMr9RCsOB6v4dtXR6+Mixx2e0N+ijmjC1EgZzSr5z4kimzs+/EyP
	 7wWJfBhyiEzMyVD45now1LH3hCLWBZBAfgGFC9BVlJl8WC2XLtDbA9a6MrQyJFl8VRHrJ
	 ZdC+eNgeiXuhKHMLBiJEUhmqI7d38sYwX45fcQEo/3Ezlckw1zOi+wkSDkfrmgxDavw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BpwS4N0y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gdb2MkfE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA85606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:00:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACA85606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BpwS4N0y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gdb2MkfE
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pUOx3512945
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:00:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=TYUf37h6hFN3qXn4whyyhQqrB7qrpKu460S
	JBsg+/CE=; b=BpwS4N0yAj8W6j6xpTOt2OdjzHrK/F0BZvNm7ZKX+7NF0EupXb0
	NGp6V+WDpVR4SO0Qplu5cPoGgzes+W35MMHz0Q5I7yr2X+nmDwgy8ovR8J6T4qef
	7fb2h9j4/F8DTVFxavsi306JnMmek8jCUA9bfYfQ70K75pQNnkgcgoRGK4xwqys1
	JIMwWMrUndaQlmdeEVBmfXLd4a72TFwrdQq8zFaSaUYDwgCqu2rVJmHkeDtnGqh+
	Q7pj3Sqe8QnOnmYIWCUz7osbYTFXdntHvjzpC0ib9xzLw1ILCVa/WbMPh9AT8voi
	2JV1EKRKDwf1jEdk22/SqBNzAvHmGAeM4XA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdbb56-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:00:41 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b574438300so1075745a91.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994040; x=1797598840; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TYUf37h6hFN3qXn4whyyhQqrB7qrpKu460SJBsg+/CE=;
        b=Gdb2MkfEOkyQ+7h/+lT3yF2InK/vYKHIQUKrrnGGYAybbTN/yAzeRyPfdGBtEcAnCV
         mjHTFNV8fr0m592oGNcmo8CykG1XsXC5yWSZkoYHdcy972/sRESD3/zTYUb9eJAexUQT
         j25gduWyXLWvgLmAALXheoL6p7rmv1D7QHIEbwPEWtJehfY4NcbluZadXHc3TomVyLOf
         LZT6YyR5mPodtif/+zwJBrXEktibFdWG6X/0VLYHvkrj142JcPZjKCtdvXMLnEZ3cAan
         yFE24caYHgAQ1C3YLtF7zWrftu8bkc0ndPDRmZmRZHdoFftzDyqYLfeeWEk7ca+pbDuY
         UAUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994040; x=1797598840;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TYUf37h6hFN3qXn4whyyhQqrB7qrpKu460SJBsg+/CE=;
        b=TuTDnceZ7Rwmw0JU6kJdc5LmqsPf8i6WrEUnKsYB/KaFGHyhE1mRUJsc9rVOHkKG1Q
         iuGyJE1dQbP1o2+sMyJT1iufsVP3sGwr4wduP2zL3a6kfWqYfweFB7bHH/TP2gBgF5or
         EO4D99eGirKjjvokaDzq5HtRJ2UWpYDW0WxFVqNmAgBO+h2eLktUu/wi/ALSMHRSOGV0
         5ExXnGMneghkdO1CQDICuiNgp2KTXzbyXFZOgmGzM3TlwEiJqC2Z28fzIdGqT2VCXGqd
         5rcj/qxBCRYyK/WwyfpBAxg5lb/wZI80JTPzG2Fld3UqC7C71lamyuxdQotdgjY5UnYW
         6etA==
X-Gm-Message-State: AB4q+uFqFs2+Teou4ofLcGH7xy/hzLwob8etKgTbbTxmu1R3u4wsmhbn
	IZcSNi6Mn23xHjb+VdHNpTWYUi+8um/1GG7iLPhJdmhayFJ/t/sAxEClXt92Yin4PfoGsoOi7E/
	OWYObyi4T7VtdE8xLcR8G4C5gXFhwHAj19hVgaxlNpsk2r4JCbc2R73lYbRT9AYT3TKmC
X-Gm-Gg: AZFdTZf1uGDJPvPdI0F0wdToaPa6mJrxOKbXM4svuDN+i993CouOY9KnNM2U4gBVg8t
	Xhvww6Ss0Cz6qMEspn6xd/0mtjpHZ2cpf0ZxaQuSgdciQg1I1ebuiQBszlSHeD2E/u0wu2UJcWa
	efZcH+ExaLsGKfi2uvYOI/w2WadHR1HBBAjql7ws7V3uHAMJOjZ1QFDNiMAKdMTA+i7byRsAZXT
	I6Jp+A7dcaNOMtmFzJhyYeb3vwR50y4QLjh/ty3OZotVbK4rQOcUzuT0FD9rNC8CP8hlMQMs+5n
	LXl798mULuyC28qfkKsW4iDN/AAsq9+/mdWK4NtVpUCsB7hvrDPNLg/ZobDeFudkcI3cOof5g9c
	cQSvzy3MurBsaZK2ILdpx2a5O/qYCLm/ocV0DS5U8T+HDJYSDw4wy/0E/CL2EB8n7goykTt94+h
	WvPnsE/Gc/2JYF/SLg2RqENtMtzIqjmdwyedVX+5N6vwroTo9HUyH7sJBX
X-Received: by 2002:a17:90b:2887:b0:3b3:c44b:b779 with SMTP id 98e67ed59e1d1-3b8ba80f341mr2004644a91.46.1796994039961;
        Fri, 11 Dec 2026 05:00:39 -0800 (PST)
X-Received: by 2002:a17:90b:2887:b0:3b3:c44b:b779 with SMTP id 98e67ed59e1d1-3b8ba80f341mr2004524a91.46.1796994037785;
        Fri, 11 Dec 2026 05:00:37 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b3edsm3682715a91.7.2026.12.11.05.00.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:00:37 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: [PATCH v4] scsi: ufs: dt-bindings: Add compatible for Seca SA8787P UFS Host Controller
Date: Fri, 11 Dec 2026 18:29:06 +0530
Message-ID: <89ff7849fac80d644e36c8df4f3da3c5e79069f7.1796993526.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-GUID: 7lbTyiKlmMimV5bQzvA7RmvO0edGTdM8
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1bf3f9 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=-HxXzDEun5oSb6KPOb8A:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: 7lbTyiKlmMimV5bQzvA7RmvO0edGTdM8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX8zEZ8gewT9up
 W2RO68ApFjflUuGNFJmM1AAm/K3KItxKJQ6hbyKtIgP3Hdy249bxG7j0IfSbUGrVjS9oSv8Xdx5
 4456SS84Amnt3pDyCytIwDXffawKdLHAxcPwnpE+FufLXo8X1lOJMFRL+iXcPr1ifIMA99HzO0m
 p2cRRaIZ7QJbIhSMsLMjtdhVCqMIZaSKVEyKAoFIZG6a4VW3PyR4IP86QZTyaHXhKerQzgKap8N
 RiP8qkrLG+VZLgmpg5DdDMOGQeBj7iQUrepU36GmiKkl0HmjEgHYDSzgcJxN8zNhWI2khosPaJZ
 FPOu2MoQkv1q4b4zObDnaVUpGOXnJbSbuwWMiJPGmAe0icd9+2mW21X00MpoyHgezCCW38ausF1
 knUtBhTyZBPxq50SxIRVqtxbj7XnOSYIR/qc+HpV8Npe/RCrunTOXKdks9K4Oe8Qn3jceh10OAZ
 Je5HiyqA+NmgicpkiRw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX4yNEsWfVmt39
 DvAzj4gIbPs/KynNsjG25DHXMpl/UvR2mg2nFzJA1W/4M9wWJYwxzNhOraE9qhX8m02WkhKx5yZ
 eB0nay4cpye8BNfFBM8FWyaND4V9CiA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

Document the UFS host controller on the Qualcomm Seca SA8787P SoC,
where it is managed by firmware over SCMI and is compatible with the
SA8255P controller.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC. The Seca SoC and board device
trees using this compatible are posted at:
https://lore.kernel.org/r/20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com

That series still uses the old qcom,secaau-ufshc name; Bartosz will
post its v3 with this compatible.

Changes in v4:
- Reword the commit message to match the I2C patch: describe the
  SA8787P model with firmware-managed resources, not Seca in general
  (Krzysztof)

Changes in v3:
- Use qcom,sa8787p-ufshc instead of qcom,secaau-ufshc: firmware-managed
  controllers use the SA8787P part number, as Nord does with SA8797P
  (Krzysztof, Bartosz)
- Reword the commit message and subject

Changes in v2:
- Fold the new compatible into an enum with the SA8797P entry
  (Krzysztof, Sashiko)
- Explain the qcom,secaau- prefix in the commit message (Sashiko)
- Rename to "SecaAU UFS Host Controller"; the Linux-managed
  qcom,seca-ufshc is documented separately by Bartosz:
  https://lore.kernel.org/r/20261127-seca-scsi-ufs-v1-1-4af7bb40c4aa@oss.qualcomm.com

v3: https://lore.kernel.org/r/d661a40b986e72a675a5315a7adec299833dca49.1796843892.git.yadu.mg@oss.qualcomm.com
v2: https://lore.kernel.org/r/2e02682435560e91d7e47ef5851054854e823249.1796217713.git.yadu.mg@oss.qualcomm.com
v1: https://lore.kernel.org/r/61136dcb5cde2c0cfe1b8f3a488e9edcf36043cf.1795517687.git.yadu.mg@oss.qualcomm.com
---
 Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml b/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml
index 66d73e9025d6..d87b2b1f1540 100644
--- a/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml
+++ b/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml
@@ -14,7 +14,9 @@ properties:
     oneOf:
       - const: qcom,sa8255p-ufshc
       - items:
-          - const: qcom,sa8797p-ufshc
+          - enum:
+              - qcom,sa8787p-ufshc
+              - qcom,sa8797p-ufshc
           - const: qcom,sa8255p-ufshc
 
   reg:

base-commit: 0caf783ff13f7742f816097f9beab830026a5983
-- 
2.43.0

