Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215841;
	b=WaZocnKF1UIxBpeYyZiV2XQVnW4u0+6Ny51ZAtJ7EZsm1qinbe8ZHKkg70c873hZDeH8
	 toSNKaAn7lgHGt73DzY7ycG0T+pYQEt25ex+yLE1vKiw521HUZPQgjevjx+8uQxknur/S
	 eanQAZMyyIB/XZHp17iSKKy7VHRaYSNMINiVVKaPC3EKeioErTKPeThBsMpA0Ghe1MUCS
	 CaqQFMwA0DnZhcUcCm4pGUYwm5lMAaTKt80PK7GeEab/HGVI3zas/IsRQ2r4ToXDTYoPG
	 fbZw4x8XulAjdu/ZGZJ7L7M0ZSyXgxwNYPeQAJVqjJ22ro5TQognoShQei20qyW+hdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215841;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PR4L/5Qn8eaxaLJ4E9F2TtxanB+fISo7K/sK1Alm4SQ=;
	b=w7XiZkbyovsWx6Vv9kUAvQNiTIkbwDtRx8H8lW7mUdA2ySx7rWbmqyKDW6wUbt9sY2o7
	 /U/2oxEeC7iDuvTmDz2TI98eaM6/2Y0wMlkFbUSqE2S+9mHauQDRG70igInBC2y32K9Y4
	 4LYiwFJibvhlzVKk54cqt/5pFxtHLpmm8166Hy4gdK9ENxXF31ch1FVFL+PXme77aEzIg
	 mquVX5cyru2lnjfRWyEe/USvpFd+LBAjqeSUkhZVPlT0bSgALKuwVfSWSFR4T4dTrxF3y
	 5aQA8RLT6mK5PTslOyJd1LHhGX9er2jqL3yAvLxs2LJgyUv7K9o3k4xII+x+76zKlOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fu8Skx79;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UTMy1mtG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC40E606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 12:50:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC40E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fu8Skx79;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UTMy1mtG
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B2d3t848576
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 12:50:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=PR4L/5Qn8ea
	xaLJ4E9F2TtxanB+fISo7K/sK1Alm4SQ=; b=Fu8Skx79PI5bokiviu+bqgVXuo1
	di2+eI5eRaRyq0fH+G/IMtoJOXQFp3dDGcxmPCLMPOTnTU4FaHUxcmNfCcQ1V8tG
	DszZ4gssOzMvMOe9ALtUazH8OtRisisYsjVzfCBeBzDuuDksAyJL23UbRhuOiO44
	yeu8KU4bVEmWEOOhJxVrIEdDlpgFj6o5lxvhdXVEO44PhxWrDN6Urs6vhY8/gG1x
	GwthMLPb5LCVdLsQJUmZKypzEqF+O54xhU4BUqA2a/kqiCn/tzOw6o/sdYuAzuOk
	ibSzM5aMfmwJCCYSGfidewTQWCZuE39nWPQZIn2fMElcr5mANwgwt8FuB5w==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj430c74-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 12:50:39 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8c5408e418bso9540594b3a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 04:50:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796215839; x=1796820639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PR4L/5Qn8eaxaLJ4E9F2TtxanB+fISo7K/sK1Alm4SQ=;
        b=UTMy1mtGVEfPuGp1usx7P2YKr9E42iu6QtSgQ9T2Eg7DxkpKUdTdEsKI3LI1GHZvRp
         qkog24du6kbvMqOftX4rOnkgFcAgX1RJUfblp1mHOsyNQRIFX+PIJeHntEm5GRVlZmol
         Nhs5VNPdCOJAOyU/0J9oerrNnLx+5/LZ2WUSPMfjWDpYoHHXuPR+nHAvYVEgkzM8lR3v
         iQggaFOjFaMlfe3xrLVsZubK/q7ph+LDiGE+LaRdCFfE8keRFtQ0lFmoGDsz3Y2bDD/4
         dBpzuOtHhAKXfPlqKfXz8i1gCE8fcT4lNjbU1whIQuolHZRvXWIigk0/XGI7lmIRfXXL
         vPhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796215839; x=1796820639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PR4L/5Qn8eaxaLJ4E9F2TtxanB+fISo7K/sK1Alm4SQ=;
        b=P7daV5Kb1ZQPnsMIunffCgg//8QltDNe/BPeTLQyvIBs5LZW2XvmOtvREmbnz3LOE/
         +URIZ1NycPIrjs7oKKl+D8+vj8N0UcmfQ1qMewUfn3tc6/FDaKa1SSo4TD/tsSVnMHBy
         /DrEZKCfSo6fw/To3kEAxchqsuE9yGBQqkJH1BlhZgPdnrRB8dkDBR5v1NB8iF/+q211
         7VxQy0vkrrTQ1/7D9FVQ/Su3wrfLtDVuS3WvbkI9ScatwOoy4szwvQnz/s/M4DIW5h4j
         UE7ls8UCnuJBLWRaNIROuabHw5+UW8/0d5syTEsTPPwG6DO0i0+RFpqSOtdLbe7L6+eS
         ZyWg==
X-Gm-Message-State: APuU4Z/KX+tM5WFqbmRshPAFh0lw0uSj1APkZTIkeltFQOQwAD+mh0/g
	Eu84Z3OEQ/BuBCpdaqBbeAhoY8vhDPOXnFMp9RUEaqdvj+S0N3kiEpi92/+h6D5mmyQnpMsGv62
	idCkEyoXJzQCGi66qyxH9mVIejFDRRtLTVVoDwUz+YUhLVKjou20gdGcm6JqGug43kZuj
X-Gm-Gg: AZFdTZfBOuSapGuruCf/YAHVwApZ8NXU3W6upGAbfIKlUrqSe59NenCknbSxzNYXA/9
	O4C6DoA5/N9sex74E+py9QKZjf3Xy9N2d4rqiDYRnsXUlk9O9umbnnZoYRSXn1Fv7dm3mAsVJ+G
	goDct72ZUdBnTcZwxDR9Aht8fLw5cKxAaq7z2MPhsraCqQTDIAKaTSiQZD3KCMtlBoMtRJTliTH
	/L+30CL7/DPhIFEDaa0WWu81xD0RdzhrMjZUBilMlZz4TpUNg4kQhzbnBQ/nP+2XY2/5/aO5js3
	NQXLbDU+wujEQlbOTibJ9Ovv80PvBOM7T3v6WcneQeBcLl3jGxEa+1uepeUt9HAYI8pAvKKJNPJ
	dRpoACdrktm9rPBV4YO/XdpBIXgzWHTF8c9OXTvyJJkI5tG1O2LeoYm+Bim9H+gCb576XrD1C6H
	/YpImBhFSvLCZV64VacOU2oFecEU2OqN0ZYzVBWoU/78WjSGH/FlEiPBM=
X-Received: by 2002:a05:6a00:32cb:b0:848:77b3:579a with SMTP id d2e1a72fcca58-8c87b8da4f3mr40550666b3a.17.1796215839315;
        Wed, 02 Dec 2026 04:50:39 -0800 (PST)
X-Received: by 2002:a05:6a00:32cb:b0:848:77b3:579a with SMTP id d2e1a72fcca58-8c87b8da4f3mr40550633b3a.17.1796215838834;
        Wed, 02 Dec 2026 04:50:38 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cdfbe269b9sm16048667b3a.20.2026.12.02.04.50.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:50:38 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: [PATCH v2 1/2] dt-bindings: mailbox: qcom-ipcc: Document Seca IPCC
Date: Wed,  2 Dec 2026 18:20:29 +0530
Message-ID: <b0ca11ef304c284dff73c28c0a4078f666e41fe5.1796215830.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796215830.git.yadu.mg@oss.qualcomm.com>
References: <cover.1796215830.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MSBTYWx0ZWRfX6oX8dKFoXynX
 RP1/zu1SksjhTgjgvi3Fu2H59wv2Cn8aq+Acl03xN6R2s9g6EJB5SCdrkP5VRUxn4E3C9nCgifz
 n+oXxLDBFhKwCYASk7zbPJheSfvCRGdKOFFVB7X5fmZTVtJhwZ8kBOeH8+Z64miOoODm+r/4ubN
 fc4O5h3bzUo1j0UVOMMmabQ5bO5gni9NIZNyDentJoBpLF7LG6qYuwrFvoxlgn87kBqMkYF0a43
 L5xkJw4T7At6pVXSjN5+tKcRacr0GaypSJqvqgses0QDceafo+LePfGmi36zq6KjRt+Dyfe2wGf
 ai22e2n7DGfP4mY3CP8VpvtEhC5DsnaAeQeeCo2yA3xBBXPLs4t9vt57RMr5v+6f76e2FtC5qeV
 +c4ZF43t/YdaEobK6Txs7vlp6aAgRqll+w3FBnRUcVgiDLY1qEDDrz8gh56Tty7+BdHS0H0QN07
 HJRC1ny18XC0ZR51hxA==
X-Authority-Analysis: v=2.4 cv=X7nHu2Te c=1 sm=1 tr=0 ts=6b10141f cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=xYG_7k4BddAoolkOkWQA:9 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MSBTYWx0ZWRfX9h/p6zegz/Bm
 EkUxXlpJdz2+jxg6TdQOqlw984GuiYLx+FgnCrm179uCWi34wMici+Glacby9VE0G6wEF2JY3pQ
 1KTw3Y5+rvey7BmRsgte/EukCrvMTX4=
X-Proofpoint-GUID: W2yFy5fh_OvSh4zPsiTlckFqj-24Yax7
X-Proofpoint-ORIG-GUID: W2yFy5fh_OvSh4zPsiTlckFqj-24Yax7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0 clxscore=1015
 priorityscore=1501 spamscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020051

Add qcom,seca-ipcc compatible string for the Inter-Processor
Communication Controller in Qualcomm Seca SoC.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mailbox/qcom-ipcc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mailbox/qcom-ipcc.yaml b/Documentation/devicetree/bindings/mailbox/qcom-ipcc.yaml
index a378fe8c7148..5734ac79024b 100644
--- a/Documentation/devicetree/bindings/mailbox/qcom-ipcc.yaml
+++ b/Documentation/devicetree/bindings/mailbox/qcom-ipcc.yaml
@@ -39,6 +39,7 @@ properties:
           - qcom,sc7280-ipcc
           - qcom,sc8280xp-ipcc
           - qcom,sdx75-ipcc
+          - qcom,seca-ipcc
           - qcom,sm6350-ipcc
           - qcom,sm6375-ipcc
           - qcom,sm8250-ipcc
-- 
2.43.0

