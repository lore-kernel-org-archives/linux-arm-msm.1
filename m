Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536748;
	b=e2ddzsiICw8UElV/vLpu/TXDT76FZgp6GD0s8vCbrAru14vfxOSUUHpvOPQlrf/juiHM
	 Ls8mNtJ9VX7xngHDEXspnS6fUse7FxWsJ1gQYEMBsQIDZwboKxbZqx7gK8P0hBu5yODte
	 VxsyvMe4e9+zm1ECSizD95yzi+y3nR/Z/MfiJ3IO6lt5cOWT0wsC6FdC7Pwf8HkskYtUv
	 eJ7F0Gfe7zwSKjM2VtXUJZMgKCKdnoVkWLzLMO7RbS6RaXArAfFDxD9u8r3aB1mnrtUPp
	 EyT2nRdZgHGGaeZhKLgv1BGSPOQs2NtcWgDVrki0ug5CauHcQ/7HdtZgbGUIt08ixTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536748;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sSkhU5UBQ4igW+SzfZvlZjDj1eMFhca5bTd9t4BJM8I=;
	b=nRlUxr4XZ9df6RImnZi2HrfRHIqG2pRZrx5cQa0TkYfG3M+eRMk8oQfWyJnTKAaDcXrq
	 SztbT16tJN3iFwJZQazoJh4r47Ru/MEWYOvN2P6Utti0tF8W32mRV9ognGbHe/Hu9nrFH
	 mV5SWBM6Dw5RaUsQjZJAxQ64mcHPVIYklOeVTKlr2QhUBa7R9rbR7bN87B3oYTCgsSb1/
	 pRkerK6oZw2mdiIaOVYCq9dHOr8gY3JvSypooHDeHA81PXWIaGVVLWXpQlcowSXaEHsj/
	 HLHlGethBJ0wSICfzc2rDZr0iqKxCqQueV0X+xpPAAhr/tdpUUlaPdox4geIOxGmMXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D+9Y3bsF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ETr/nSOD";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E454606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E454606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D+9Y3bsF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ETr/nSOD
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJbDns1018088
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:45:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sSkhU5UBQ4igW+SzfZvlZjDj1eMFhca5bTd9t4BJM8I=; b=D+9Y3bsFAG3EPyrh
	T7K49tkGUAc7Ik4fwXPDbHtkmd0dyfPZmrLvqbC3FV0p8XpcFpBtxwoEQdELJBRi
	pmjtIaEa7Cdru/wTHSyc62xCeDqxlV+Zflj5znoTq8CZlzE8CWi+9oaBe7fYYLpd
	w/USPOgDrvxr5ldVlFNniZWXx9pV9+suzsQNZ0cGZ3lWPNsvYEjVTQXaNFtF0N3P
	nCcMiyV/GunxOeR1IJov8GDbChCpd+xDUySuDKI6xsbZypM6fL/lTF02z0Ymto0W
	DeWX1IqtXHEn+AesCqxqF6oSzpk/TfEdef0MBbrzpE/9Mcf5WPNnqxOFg/o6xHIw
	ceG7Dw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdceaefh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:45:46 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f33438950so242853285a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:45:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797536745; x=1798141545; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sSkhU5UBQ4igW+SzfZvlZjDj1eMFhca5bTd9t4BJM8I=;
        b=ETr/nSODZpOOMbxSbXFKdqIg7GpOv+dv4g3liTgJhcx6hGqLYLMsRKIYmgQfVmqs4T
         3EbpwrryZ1xoWS5IwzaVAcKacN9In85CYzfyyLwLYO/NLj5WPJLAEu7UiB2Tebvy6zZn
         bCyI2uDG8j0nGUxe+fKOjIB9A/Bbs5aoM7vHfT4bxpHNrweE1tUnlIX0/cUym5Op3Ept
         MQ22HsqUo6tZ61U4p3qM2WU8frjyIl+QaLFnFR6YAszsUp6Notib+jIW0iZo9zQOVyDL
         lphKcxyBlxgB4OhWr9y95zbhZhZ/yAlNjRg7Tdl06pd6KhL3X8sJb6WcP+TTlh8Rordt
         FnSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536745; x=1798141545;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sSkhU5UBQ4igW+SzfZvlZjDj1eMFhca5bTd9t4BJM8I=;
        b=WBz27woyziYhbr7SB637H2WpIWPdS2avlan7Bb9Ihhibpx6z2QyQOsJ0A0vGo6UbrW
         FdpO+g10Z+FScy54vIzbYlCuyhqnYf9lwFQC8kKfO/7ScbWBYJBbz3+/YIJn+xOk/V42
         MeObwQO69/GED5I5Fcbh4apDjTZq4wHsUVNxaQJnbswsmJb9V0B43ajWFtpwyIzvKW7+
         sF7alFJF+az8IS5X2G/v4bVp5Y4BcnUjTYupHeruPDSOunFb8ma6KkcFqTBj5+rrZ0C9
         LFswC1JTSKJVj7SJQXYkJYNbhg9QndpS+lUCyXxzK06YEF8O5pWwi9oX6mV/bUYtrbS9
         bubw==
X-Forwarded-Encrypted: i=1; AL+hErHnODjfZD7XtOUDDW2IXD4BYRicUThLtNPDTDup+J+93qnDZjgvKJPcLgpMyZxJKsYSMvEY+MAw/GJ1654S@vger.kernel.org
X-Gm-Message-State: AB4q+uEVRoJs0FRBGJ6HFk3AxjMbKxWwO70H6ldNb5p+QPC8Eh7ewLwJ
	E1DOLUCa9NIEFpMxZ49LfrGfCcOJC4X3sTgOVb4v/A0VYR9dxzGeYwHeV93RwMLWoKLFGSmHi1V
	y2yLsbIX/dcU7QM55yDIFHiiqH9pgDuxEPENQXStTW4YEPVltCRQ+PNq9XTaW+S+glgTv
X-Gm-Gg: AZFdTZfIVxRVvh6tyvsyG95ARqt88Vp15X5IQAhrVMtwU03EhBFtH+g/eC7OIlhNp9v
	Sv4Ep/m9FJzdcj8gBCGcyN5dm55meIc8sEGC2tm1J8dFwaaaIFRzO+UWEKi38+gQiM8NfNSVXCa
	5bcltakeDK65aFzeQaHfWYMd3hgdL+105MDCnuLCSbz7q55vrfn84vtCZKPA1IJS9ZsUWjKiUS8
	FcPiW9K82KBgOlNaJ+hO28pbnInf2AEFMpTA5/58nMT7S+1tXaffCRoEX9b48HxK0Z2G66k97di
	scq5c51cC3ZbWWQgRHFiGCwUN+xBGPgwFHNcBPZmiEzlAfjcIN2dKP//PgTrtdcG87vfjsQwzER
	p/5Vdali3xjueTdFbzSVKNVNUv5lzM7DdRuWhAig/CXMX0VD0GwVGRViBYeyxXSbWGkNFvK9dr+
	xiWF4j/aK4WxDlJqnMf0ydMnGizrAMD+tsHn98ZtwGbb5GTtwVssO77C2t2y3MXrQkBFSZYSET
X-Received: by 2002:a05:620a:288b:b0:93c:c2d5:1ae5 with SMTP id af79cd13be357-94f0e97916cmr540615885a.7.1797536745431;
        Thu, 17 Dec 2026 11:45:45 -0800 (PST)
X-Received: by 2002:a05:620a:288b:b0:93c:c2d5:1ae5 with SMTP id af79cd13be357-94f0e97916cmr540608785a.7.1797536744837;
        Thu, 17 Dec 2026 11:45:44 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56720cfebsm190620e87.11.2026.12.17.11.45.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:45:43 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 21:45:31 +0200
Subject: [PATCH v2 3/5] dt-bindings: remoteproc: qcom,sm8150-pas: Add
 SM8150 fallback for SC8180X SLPI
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
Message-Id: <20261217-sdm845-slpi-v2-3-f1c3ef227739@oss.qualcomm.com>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
In-Reply-To: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1417;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=nuOxymRWzGBYWZN3eBrKVV3b7zBmPpu/4iwqWOiE03c=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJDve4pcB5n7hTD0hvfMdevcf3UxQZAqVX3/Ko
 3JdOui3FJWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQ73gAKCRCLPIo+Aiko
 1QfAB/4/bYmYYCFQQ6PhL+V1kHseuJeOqvB6R2xJz1j+skFC0/lG1XrdgO3l/z8pdCi5p8A/P6t
 oYNihViq5ur57gU2FEfctbgW3DQV+GP177SeE6N9TiR//CQW7c3veO3u1dAmfTF4TIIIZhclD8Q
 q0/6kdiNBd0XueOZQnkdyJH8cJbr/1UhhKTUpokfvZcyg8xSvdFN3LB+Ijw0T6MEdq6Fty4Hov2
 LzXFTtFqT8qxTP68P2H5XEKSErxGSNt7QXDZX3on8rdG2+gp4Fmry773igRLjcGWXk+oMX4q6Ix
 y83Y/nFzWWld1xgsFP8PDJiHc3U5+pB+j/CQs2KUGQ5V0JCu
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b243bea cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=9dXi-s5FyU_AJc8qIs8A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: mr1CIkNWLZf6aT3ZLjwOhBg78ctDL351
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX7kcBVmwynL94
 DkjgxdPsor8A3lf5kpKyZUQOp696RzFN9va7Mn7qPOeB7ffKUj0t8P3WjeQ+wIoHuSuOR7/s3Fw
 vuywAV2/AwiHCE40iPQ1T/aIHxPbtPg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX9sB1bblSAWvH
 AfM+gmfzdVoR16h0Dbtt/tQnkej/8hCm+jrPV0jdwhxWR89CGS8nkPcVPCRxvAZUMXAsNxNH4yc
 z1v/IFbjlacEiGEcXiqigyLI1mfNhIw6UcPINL9vP/TIKlj95hyjn5JkJFqgUPWqNyPkGSBh+Fo
 6xqvrVBm7AynSyBK8r4nPAVptap2po44gf8G7tYDj+rMwgM+9BsXAP7mw/6x1qbtHEjPV2aZl7m
 kgYr9M+2QBQpf3b8ZkDXicn9+LnLjps3LTi66wbZe4z/zNaqY5rZg2JAJDWCqd86Xp6d/ItZ2G+
 72EUDFknT44DlobkwkNI70x2C1dNLR/9dzpGU8eWYDHBU6Otp4NZYOBFTj84eJ3P35Xw+DdzEug
 kvcLUrjIs3kGDOQAFgOg4bej7g/YGII9TCBGYy5YUyvvHHOKxhnN4hvo0yQEksCwGcaS7G+4kIQ
 0wCcP9MCN+EtYDZh3KQ==
X-Proofpoint-GUID: mr1CIkNWLZf6aT3ZLjwOhBg78ctDL351
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170078

The SC8180X SLPI compatible is documented on its own, but nothing uses
it, and the SLPI has the same PAS interface as on SM8150: the same PAS
ID, power domains, interrupts and crash reason item. Make
qcom,sm8150-slpi-pas its fallback, so that the remoteproc driver doesn't
need a separate match entry. With no users of the standalone compatible,
this doesn't break the ABI.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml
index 5a7c5f8c92d1..e97059f52585 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml
@@ -24,10 +24,13 @@ properties:
           - enum:
               - qcom,qcs615-cdsp-pas
           - const: qcom,sm8150-cdsp-pas
+      - items:
+          - enum:
+              - qcom,sc8180x-slpi-pas
+          - const: qcom,sm8150-slpi-pas
       - enum:
           - qcom,sc8180x-adsp-pas
           - qcom,sc8180x-cdsp-pas
-          - qcom,sc8180x-slpi-pas
           - qcom,sm8150-adsp-pas
           - qcom,sm8150-cdsp-pas
           - qcom,sm8150-mpss-pas

-- 
2.47.3

